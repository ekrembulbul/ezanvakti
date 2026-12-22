import 'dart:async';
import 'dart:io';
import '../../l10n/l10n_extensions.dart';
import 'package:flutter/foundation.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/providers/app_state.dart';
import '../../core/models/notification_setting.dart';

import '../../core/di/service_locator.dart';
import '../../core/interfaces/alarm_service.dart';
import '../../core/models/mission_stop_event.dart';
import '../screens/mission_launcher.dart';
import '../../core/models/location.dart';
import '../../core/interfaces/local_storage.dart';
import '../../core/utils/app_logger.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../features/sermons/domain/sermon.dart';
import '../../features/sermons/domain/sermon_repository.dart';
import '../screens/sermon_list_screen.dart';
import '../widgets/sermons/sermon_presentation.dart';
import '../services/nearby_mosques_launcher.dart';
import '../widgets/tools/nearby_mosques_flow.dart';
import '../../features/daily_content/domain/daily_content.dart';
import '../../features/daily_content/domain/daily_content_repository.dart';
import '../../features/prayer_times/domain/prayer_times_repository.dart';
import '../../features/alarms/domain/alarms_manager.dart';
import '../../features/notifications/domain/skip_manager.dart';
import '../../features/notifications/domain/notification_settings_manager.dart';
import '../../features/location/domain/location_repository.dart';
import '../../features/location/domain/location_service.dart';
import '../../features/location/domain/location_monitor_service.dart';
import '../../core/interfaces/notification_service.dart';
import '../screens/home_screen.dart';
import '../screens/calendar_screen.dart';
import '../screens/settings_screen.dart';
import '../screens/quiet_windows_screen.dart';
import '../screens/tools_screen.dart';
import '../../features/home_widget/domain/widget_labels_factory.dart';
import '../../features/ramadan/domain/ramadan_mode.dart';
import '../screens/prayer_tune_screen.dart';
import '../screens/location_list_screen.dart';
import '../screens/location_migration_screen.dart';
import '../../features/location/domain/location_migration_service.dart';
import '../screens/reminders_screen.dart';
import '../../features/location/data/gps_location_service.dart';
import '../../features/location/data/places_api.dart';
import '../utils/location_error_text.dart';
import '../services/data_loader_service.dart';
import '../services/day_rollover.dart';
import '../../core/interfaces/widget_publisher.dart';
import '../../features/home_widget/domain/widget_snapshot_publish.dart';
import '../services/reminder_rescheduler.dart';
import '../controllers/location_monitor_controller.dart';
import '../../core/theme/theme_controller.dart';
import '../widgets/common/app_nav_bar.dart';
import '../widgets/common/main_tab_scaffold.dart';
import '../../features/ramadan/domain/imsakiye_repository.dart';
import '../../features/prayer_times/domain/calendar_month_repository.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with WidgetsBindingObserver {
  LocationMonitorController? _locationMonitorController;
  Timer? _midnightTimer;
  bool _isRefreshingGps = false;
  int _tabIndex = 0;
  DateTime? _lastResumeReschedule;
  late final GpsLocationService _locationService;
  late final DataLoaderService _dataLoaderService;
  late final ImsakiyeLoader _imsakiyeLoader;
  late final CalendarMonthLoader _calendarMonthLoader;
  int _calendarRevision = 0;

  @override
  void initState() {
    super.initState();
    _refreshAlarmSupport();
    WidgetsBinding.instance.addObserver(this);
    final logger = AppLogger();
    logger.debug('HomePage initState called');
    _initializeServices();
    _listenOnceAlarmsChanged();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      logger.debug('PostFrameCallback executing');
      _loadGeneralSettings();
      _refreshRamadanMode();
      _loadPrayerData();
      unawaited(_loadDailyContent());
      unawaited(_loadSermons());
      _startLocationMonitoring();
      _scheduleMidnightRefresh();
      // Soguk acilis `resumed` yasam dongusu olayi uretmiyor: uygulama
      // tamamen kapatilmisken alarm durdurulup acilirsa gorev ekrani hic
      // acilmiyor, dahasi bekleyen oturum `AppState`e hic yazilmadigi icin
      // ertelenmis gorevli alarm kapatilabilir/atlanabilir hale geliyordu.
      openMissionIfPending(context);
    });
  }

  void _initializeServices() {
    _imsakiyeLoader = ImsakiyeRepository(
      ServiceLocator().get<PrayerTimesRepository>(),
    ).load;
    _calendarMonthLoader = CalendarMonthRepository(
      ServiceLocator().get<PrayerTimesRepository>(),
    ).load;
    _locationService = ServiceLocator().get<GpsLocationService>();
    _dataLoaderService = DataLoaderService(
      prayerTimesRepository: ServiceLocator().get<PrayerTimesRepository>(),
      notificationService: ServiceLocator().get<NotificationService>(),
      settingsManager: ServiceLocator().get<NotificationSettingsManager>(),
      skipManager: ServiceLocator().get<SkipManager>(),
      logger: AppLogger(),
    );
  }

  /// Planlayıcı çalışı biten tek seferlik alarmı kendisi kapatır, boş hedef
  /// gününü onarır (ADR 0007). Planlamayı tetikleyen yollar (açılış, ön
  /// plana dönüş, görev sonu, ayar değişikliği) listeyi yeniden okumuyor;
  /// okunmazsa satır eski hâlini göstermeye devam ederdi.
  StreamSubscription<Set<String>>? _onceAlarmsChanged;

  void _listenOnceAlarmsChanged() {
    final locator = ServiceLocator();
    if (!locator.isRegistered<AlarmsManager>()) return;
    _onceAlarmsChanged = locator
        .get<AlarmsManager>()
        .scheduler
        .onceAlarmsChanged
        .listen((_) => unawaited(_reloadAlarms()));
  }

  Future<void> _reloadAlarms() async {
    try {
      final alarms = await ServiceLocator().get<AlarmsManager>().getAlarms();
      if (mounted) context.read<AppState>().setAlarms(alarms);
    } catch (error, stackTrace) {
      AppLogger().warning('Alarm list refresh failed', error, stackTrace);
    }
  }

  @override
  void dispose() {
    _onceAlarmsChanged?.cancel();
    _missionStops?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    _midnightTimer?.cancel();
    _locationMonitorController?.stopMonitoring();
    super.dispose();
  }

  /// Gece yarısında vakit verisini tazeler.
  ///
  /// Vakit tablosu miladi takvim gününe bağlı; gün dönünce ekrandaki her şey
  /// (tarih satırı, ızgara, gün cetveli) dünü göstermeye devam ediyordu.
  /// Yeni günün verisi zaten önbellekteki pencerede olduğu için ağ gerekmez.
  void _scheduleMidnightRefresh() {
    _midnightTimer?.cancel();
    _midnightTimer = Timer(delayToNextMidnight(DateTime.now()), () {
      if (!mounted) return;
      _loadPrayerData();
      unawaited(_loadDailyContent());
      unawaited(_loadSermons());
      _scheduleMidnightRefresh();
      // Gün dönünce Ramazan'a girilmiş ya da çıkılmış olabilir.
      _refreshRamadanMode();
      openMissionIfPending(context);
    });

    // Uygulama on plandayken alarm durdurulursa hicbir yasam dongusu olayi
    // tetiklenmiyor; native bildirimi dinlemezsek gorev ekrani hic acilmaz.
    _missionStops ??= ServiceLocator().get<AlarmService>().missionStops.listen((
      _,
    ) {
      if (mounted) openMissionIfPending(context);
    });
  }

  StreamSubscription<MissionStopEvent>? _missionStops;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Yerel bildirimler arka planda kendiliğinden uzamaz; her ön plana gelişte
    // mevcut vakitlerle yeniden planlamak, kullanıcı uzun süre açmasa bile
    // 7 günlük pencereyi güncel tutar.
    if (state == AppLifecycleState.resumed) {
      // Dilim sınırı timer'ı uygulama askıdayken tetiklenmez; ön plana
      // dönünce paleti yeniden hesaplat.
      ServiceLocator().get<ThemeController>().refresh();

      // iOS'ta stop intent once arka planda kaydeder, sonra one gelmeyi
      // *dener*; telefon kilitliyse gelemez (8 Eylul cihaz bulgusu). Bu
      // yuzden bekleyen gorev, uygulama ne zaman one gelirse burada acilir.
      openMissionIfPending(context);

      // Gün dönümü timer'ı da askıdayken tetiklenmez: uygulama gece açık
      // bırakılıp sabah öne getirilirse veri dünde kalırdı.
      _scheduleMidnightRefresh();
      unawaited(_loadDailyContent());
      unawaited(_loadSermons());
      final appState = context.read<AppState>();
      if (isPrayerDataStale(appState.todaysPrayerTime, DateTime.now())) {
        _loadPrayerData();
        return;
      }

      _rescheduleOnResume();
    }
  }

  DailyContent? _dailyContent;

  SermonSummary? _featuredSermon;

  /// Hutbe kartı için liste; hata vakit akışını etkilemez.
  Future<void> _loadSermons() async {
    if (!mounted || !ServiceLocator().isRegistered<SermonRepository>()) return;
    try {
      final index = await ServiceLocator().get<SermonRepository>().index();
      if (!mounted) return;
      setState(
        () =>
            _featuredSermon = SermonRepository.featured(index, DateTime.now()),
      );
    } catch (e, s) {
      AppLogger().warning('Sermon index load failed', e, s);
    }
  }

  Future<bool> _openUrl(Uri uri) =>
      launchUrl(uri, mode: LaunchMode.inAppBrowserView);

  void _openSermons() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SermonListScreen(
          repository: ServiceLocator().get<SermonRepository>(),
          openUrl: _openUrl,
        ),
      ),
    );
  }

  void _openFeaturedSermon(SermonSummary sermon) {
    openSermon(
      context,
      sermon: sermon,
      repository: ServiceLocator().get<SermonRepository>(),
      openUrl: _openUrl,
    );
  }

  void _findMosques() {
    final location = context.read<AppState>().activeLocation;
    if (location == null) return;
    showNearbyMosquesFlow(
      context,
      location: location,
      launcher: ServiceLocator().get<NearbyMosquesLauncher>(),
      gps: ServiceLocator().get<GpsLocationService>(),
    );
  }

  /// Günün içeriği yalnız Türkçe arayüzde istenir; hata vakit akışını
  /// etkilemez (depo fırlatmaz).
  Future<void> _loadDailyContent() async {
    if (!mounted ||
        Localizations.localeOf(context).languageCode != 'tr' ||
        !ServiceLocator().isRegistered<DailyContentRepository>()) {
      return;
    }
    final content = await ServiceLocator().get<DailyContentRepository>().load();
    if (!mounted) return;
    setState(
      () => _dailyContent = DailyContentRepository.visible(
        content,
        DateTime.now(),
      ),
    );
  }

  Future<void> _rescheduleOnResume() async {
    final now = DateTime.now();
    // Gereksiz tekrar planlamayı önlemek için en fazla saatte bir.
    if (_lastResumeReschedule != null &&
        now.difference(_lastResumeReschedule!) < const Duration(hours: 1)) {
      return;
    }

    final appState = context.read<AppState>();
    final location = appState.activeLocation;
    final prayerTimes = appState.prayerTimes;
    if (location == null || prayerTimes.isEmpty) return;

    _lastResumeReschedule = now;
    try {
      await ServiceLocator().get<ReminderRescheduler>().reschedule(
        location: location,
        prayerTimes: prayerTimes,
        skips: appState.skips,
      );
      AppLogger().debug('Notifications + alarms rescheduled on resume');
    } catch (e) {
      AppLogger().warning('Resume reschedule failed (ignored)', e);
    }
  }

  /// Genel tercihleri depodan okuyup [AppState]'e taşır; saat biçimi ve
  /// otomatik konum bu tek kaynaktan okunuyor.
  /// Ramazan modu; gün dönümünde ve açılışta hesaplanır.
  bool _ramadanActive = false;

  /// Ramazan'ın ilk gününde sahur/iftar hatırlatmaları bir kez önerilir.
  static const String _ramadanPromptKey = 'ramadan_prompt_year';

  Future<void> _refreshRamadanMode() async {
    final settings = await ServiceLocator()
        .get<LocalStorage>()
        .getGeneralSettings();
    if (!mounted) return;
    final todayHijri = context.read<AppState>().todaysPrayerTime?.hijri;
    final active = settings.ramadanMode && RamadanMode.isActiveFor(todayHijri);
    setState(() => _ramadanActive = active);
    if (active) await _maybeOfferRamadanReminders();
  }

  /// Yılda bir kez sorar; kullanıcı reddetse de o Ramazan boyunca tekrar
  /// sormaz — ısrarcı olmak istemiyoruz.
  Future<void> _maybeOfferRamadanReminders() async {
    final storage = ServiceLocator().get<LocalStorage>();
    final year = context.read<AppState>().todaysPrayerTime?.hijri?.year;
    if (year == null) return; // Hicri verisi yok: sormayı erteliyoruz
    final hijriYear = year.toString();
    final asked = await storage.getSetting(_ramadanPromptKey);
    if (asked == hijriYear || !mounted) return;
    await storage.setSetting(_ramadanPromptKey, hijriYear);
    if (!mounted) return;

    final accepted = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(dialogContext.l10n.ramadanSetupTitle),
        content: Text(dialogContext.l10n.ramadanSetupBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(dialogContext.l10n.actionCancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(dialogContext.l10n.ramadanSetupAccept),
          ),
        ],
      ),
    );
    if (accepted != true || !mounted) return;
    await _addRamadanReminders();
  }

  /// Sahur ve iftar hatırlatmalarını **normal bildirim satırları** olarak
  /// ekler: Hatırlatıcılar listesinde görünür, silinebilir. Gizli otomatik
  /// bildirim yok.
  Future<void> _addRamadanReminders() async {
    final manager = ServiceLocator().get<NotificationSettingsManager>();
    final l10n = context.l10n;
    await manager.addSetting(
      NotificationSetting(
        prayerType: PrayerType.fajr,
        isActive: true,
        minutesBefore: 45,
        label: l10n.ramadanSuhoorLabel,
      ),
    );
    await manager.addSetting(
      NotificationSetting(
        prayerType: PrayerType.maghrib,
        isActive: true,
        label: l10n.ramadanIftarLabel,
      ),
    );
    if (!mounted) return;
    final appState = context.read<AppState>();
    appState.setNotificationSettings(await manager.getSettings());
    await _rescheduleReminders();
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(content: Text(context.l10n.ramadanRemindersAdded)),
      );
  }

  Future<void> _loadGeneralSettings() async {
    final settings = await ServiceLocator()
        .get<LocalStorage>()
        .getGeneralSettings();
    if (!mounted) return;
    context.read<AppState>().setGeneralSettings(settings);
  }

  Future<void> _startLocationMonitoring() async {
    final appState = context.read<AppState>();
    // Kullanıcı otomatik izlemeyi kapattıysa GPS hiç açılmaz.
    if (!appState.generalSettings.autoLocation) return;
    _locationMonitorController = LocationMonitorController(
      monitorService: ServiceLocator().get<LocationMonitorService>(),
      locationService: ServiceLocator().get<LocationService>(),
      logger: AppLogger(),
      onLocationChanged: (newLocation) async {
        appState.setActiveLocation(newLocation);
        await _loadPrayerData(forceRefresh: true);
      },
    );
    await _locationMonitorController?.startMonitoring(appState.activeLocation);
  }

  Future<void> _manualGpsRefresh() async {
    if (_isRefreshingGps) return;

    setState(() => _isRefreshingGps = true);

    final logger = AppLogger();
    final appState = context.read<AppState>();
    // `await` sonrasi context kullanilamaz; ceviri simdi yakalaniyor.
    final l10n = context.l10n;

    try {
      logger.debug('Manual GPS refresh triggered');

      final resolution = await _locationService.locate();

      final locationRepository = ServiceLocator().get<LocationRepository>();
      final savedLocation = await locationRepository.saveOrUpdateGpsLocation(
        resolution.location,
      );
      await locationRepository.setActiveLocation(savedLocation);
      appState.setActiveLocation(savedLocation);

      await _loadPrayerData(forceRefresh: true);

      if (mounted) {
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(
              content: Text(context.l10n.gpsUpdated(savedLocation.displayName)),
            ),
          );
      }

      logger.debug('Manual GPS refresh completed');
    } catch (e) {
      logger.error('Manual GPS refresh failed', e);
      if (mounted) {
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(
              content: Text(l10n.errorGpsRefresh(locationErrorText(l10n, e))),
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
          );
      }
    } finally {
      if (mounted) {
        setState(() => _isRefreshingGps = false);
      }
    }
  }

  /// Vakit penceresini yükler ve bildirim/alarm planlamasını tazeler.
  ///
  /// Tek giriş noktası: açılış, GPS güncellemesi, konum değişimi, hesaplama
  /// ayarı değişimi ve kullanıcının manuel yenilemesi hep buradan geçer.
  /// Sesli alarm desteği tek yerden (AppState) okunur; Sıradaki kartı ve
  /// Hatırlatıcılar ekranı aynı bilgiye bakar. Köprü cevap veremezse
  /// varsayılan (açık) kalır: yanlışlıkla kapatmak, açık bırakmaktan kötü.
  Future<void> _refreshAlarmSupport() async {
    try {
      final supported = await ServiceLocator()
          .get<AlarmService>()
          .isSupported();
      if (mounted) context.read<AppState>().setAlarmsSupported(supported);
    } catch (error, stackTrace) {
      AppLogger().warning('Alarm support check failed', error, stackTrace);
    }
  }

  Future<void> _loadPrayerData({bool forceRefresh = false}) async {
    final logger = AppLogger();
    final appState = context.read<AppState>();
    final location = appState.activeLocation;

    if (location == null) {
      logger.warning('No active location found, skipping data load');
      return;
    }

    if (!location.isMapped) {
      // Eski kayıt henüz Diyanet ilçesine bağlanmadı (açılışta ağ yoktu);
      // vakit çekilemez. Mesaj gösterilir, eşleme yeniden denenir.
      appState.setError(context.l10n.locationNeedsVerification);
      appState.setRefreshing(false);
      await _verifyLocation();
      return;
    }

    appState.setRefreshing(true);
    appState.clearError();

    try {
      // Alarmlar depodan gelir, ağa bağlı değil: vakit isteği sürerken ya da
      // başarısız olsa da liste dolu olsun.
      final alarmsManager = ServiceLocator().get<AlarmsManager>();
      try {
        await alarmsManager.ensureDefaultSeeded();
      } catch (e, s) {
        // Hazır alarm kolaylık; eklenemezse vakitler yine yüklenir.
        logger.warning('Default alarm seeding failed', e, s);
      }
      appState.setAlarms(await alarmsManager.getAlarms());
      final data = await _dataLoaderService.loadPrayerData(
        location,
        forceRefresh: forceRefresh,
      );

      appState.setTodaysPrayerTime(data.today);
      appState.setTomorrowsPrayerTime(data.tomorrow);
      appState.setPrayerTimes(data.all);
      appState.setLastUpdateTime(data.lastUpdate);
      appState.setNotificationPermission(data.hasPermission);
      appState.setNotificationSettings(data.settings);
      appState.setSkips(data.skips);
      appState.setRefreshing(false);

      // Palet gün dilimini vakitlerden hesaplar; beslenmezse hep akşam
      // fallback'inde (D5) kalır.
      ServiceLocator().get<ThemeController>().updatePrayerTimes(
        today: data.today,
        tomorrow: data.tomorrow,
      );

      logger.debug('Prayer data loaded: ${data.all.length} days');

      // Ramazan modu bugünün Hicri'sinden okunur; veri yeni geldi.
      if (mounted) await _refreshRamadanMode();

      await ServiceLocator().get<ReminderRescheduler>().reschedule(
        location: location,
        prayerTimes: data.all,
        skips: data.skips,
      );

      // Widget kendi sürecinde `AppLocalizations`a erişemiyor; metinler
      // uygulamanın diliyle birlikte gönderiliyor.
      await publishWidgetSnapshot(
        publisher: ServiceLocator().get<WidgetPublisher>(),
        logger: logger,
        location: location,
        prayerTimes: data.all,
        now: DateTime.now(),
        labels: mounted ? widgetLabelsFrom(context.l10n) : null,
        l10n: mounted ? context.l10n : null,
      );
      // Sabit "sıradaki vakit" satırının tercihi (Android): ayar ekranı hiç
      // açılmasa da native taraf güncel değeri görsün.
      try {
        await ServiceLocator()
            .get<WidgetPublisher>()
            .publishNextPrayerNotification(
              appState.generalSettings.nextPrayerNotification,
            );
      } catch (e) {
        logger.warning('Next prayer notification publish failed', e);
      }
    } catch (e) {
      logger.error('Failed to load prayer data', e);
      appState.setError(mounted ? context.l10n.errorDataLoad(e) : e.toString());
      appState.setRefreshing(false);
    }
  }

  /// Eşlenmemiş aktif konumu yeniden eşlemeyi dener; belirsizse doğrulama
  /// ekranını açar. Hata sessizce kalır (mesaj zaten ekranda), yenileme
  /// tekrar dener.
  Future<void> _verifyLocation() async {
    final locator = ServiceLocator();
    final repository = locator.get<LocationRepository>();
    try {
      final report = await locator.get<LocationMigrationService>().run();
      if (!mounted) return;
      if (report.needsUserInput) {
        await Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => LocationMigrationScreen(
              report: report,
              locationRepository: repository,
              placesApi: locator.get<PlacesApi>(),
              onFinished: () async {
                if (mounted) Navigator.of(context).pop();
              },
            ),
          ),
        );
      }
      final active = await repository.getActiveLocation();
      if (!mounted || active == null || !active.isMapped) return;
      context.read<AppState>().setActiveLocation(active);
      context.read<AppState>().clearError();
      await _loadPrayerData(forceRefresh: true);
    } catch (e) {
      AppLogger().warning('Location verification deferred', e);
    }
  }

  /// Kullanıcının tetiklediği yenileme (aşağı çekme, takvim ekranı).
  Future<void> _refreshData() => _loadPrayerData(forceRefresh: true);

  /// Takvim sekme değil, Vakitler ekranından ve Araçlar'dan açılan bir
  /// sayfadır; ayları depodan kendisi okur (ADR 0004). Consumer etkin konum
  /// değişince ekranı yeni konumla yeniden kurar, ekran aynı ayı yeniden yükler.
  void _openCalendar() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => Consumer<AppState>(
          builder: (context, appState, child) => CalendarScreen(
            monthLoader: _calendarMonthLoader,
            imsakiyeLoader: _imsakiyeLoader,
            calculationRevision: _calendarRevision,
            location: appState.activeLocation!,
          ),
        ),
      ),
    );
  }

  void _navigateToSettings() async {
    final appState = context.read<AppState>();

    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => SettingsScreen(
          currentLocation: appState.activeLocation!,
          onChangeLocation: _navigateToLocationList,
          onPrayerTune: _navigateToPrayerTune,
          onQuietWindows: _navigateToQuietWindows,
          onNotificationPrefsChanged: _rescheduleReminders,
          mapsLauncher: Platform.isIOS
              ? ServiceLocator().get<NearbyMosquesLauncher>()
              : null,
        ),
      ),
    );
  }

  /// Bildirim tercihleri değişti: planlama güncel ayarla yeniden kurulur.
  Future<void> _rescheduleReminders() async {
    final appState = context.read<AppState>();
    await ServiceLocator().get<ReminderRescheduler>().reschedule(
      location: appState.activeLocation,
      prayerTimes: appState.prayerTimes,
      skips: appState.skips,
    );
  }

  void _navigateToQuietWindows() {
    Navigator.of(context).push(
      MaterialPageRoute(
        // Pencere değişince planlama hemen tazelenir; kullanıcı ayarı
        // yaptıktan sonra uygulamayı yeniden açmak zorunda kalmasın.
        builder: (_) => QuietWindowsScreen(onChanged: _rescheduleReminders),
      ),
    );
  }

  void _navigateToPrayerTune() async {
    final storage = ServiceLocator().get<LocalStorage>();
    final current = await storage.getPrayerTuneSettings();
    if (!mounted) return;

    final tune = await Navigator.of(context).push<Map<PrayerType, int>>(
      MaterialPageRoute(
        builder: (_) => PrayerTuneScreen(initial: current.tune),
      ),
    );
    if (tune == null || mapEquals(tune, current.tune)) return;

    await storage.savePrayerTuneSettings(current.copyWith(tune: tune));
    // Veri aynı, yalnızca okunuşu değişti (ADR 0004): önbellek geçerli.
    await _reloadAfterTuneChange();
  }

  /// Düzeltme değişti: veri aynı, yalnızca okunuşu değişti. Ekran, bildirim,
  /// alarm ve widget güncel değeri alsın diye yeniden yüklenir.
  Future<void> _reloadAfterTuneChange() async {
    if (mounted) setState(() => _calendarRevision++);
    await _loadPrayerData();
  }

  void _navigateToLocationList() async {
    final appState = context.read<AppState>();
    final locationRepository = ServiceLocator().get<LocationRepository>();

    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => LocationListScreen(
          locationRepository: locationRepository,
          placesApi: ServiceLocator().get<PlacesApi>(),
          gpsService: _locationService,
          currentLocation: appState.activeLocation,
          onLocationSelected: (location) async {
            await _switchLocation(location);
          },
        ),
      ),
    );
  }

  Future<void> _switchLocation(Location newLocation) async {
    final logger = AppLogger();
    final appState = context.read<AppState>();
    final locationService = ServiceLocator().get<LocationService>();

    logger.debug('Switching location to: ${newLocation.displayName}');

    try {
      // Tek kanonik yol: aktif konumu ayarlama, hesaplama parametresi değişince
      // önbellek geçersizleştirme ve eski konumun bildirimlerini iptal etme
      // domain LocationService'e delege edilir. Vakit verisinin yüklenmesi ve
      // bildirimlerin yeniden planlanması aşağıdaki _loadPrayerData'da kalır
      // (tek veri yükleme penceresi; çift çekim olmaz).
      await locationService.changeLocation(newLocation);
      appState.setActiveLocation(newLocation);

      appState.clearPrayerTimes();
      appState.setTodaysPrayerTime(null);
      appState.setTomorrowsPrayerTime(null);

      await _loadPrayerData(forceRefresh: true);

      logger.debug('Location switched successfully');
    } catch (e) {
      logger.error('Failed to switch location', e);
      if (mounted) {
        ScaffoldMessenger.of(context)
          ..clearSnackBars()
          ..showSnackBar(
            SnackBar(content: Text(context.l10n.errorLocationChange(e))),
          );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return MainTabScaffold(
      selectedIndex: _tabIndex,
      onChanged: (index) => setState(() => _tabIndex = index),
      items: [
        NavItem(
          label: context.l10n.navPrayerTimes,
          icon: Icons.schedule_rounded,
        ),
        NavItem(
          label: context.l10n.navReminders,
          icon: Icons.notifications_rounded,
        ),
        NavItem(label: context.l10n.navTools, icon: Icons.handyman_rounded),
      ],
      children: [
        Consumer<AppState>(
          builder: (context, appState, child) {
            return HomeScreen(
              ramadanActive: _ramadanActive,
              dailyContent: _dailyContent,
              featuredSermon: _featuredSermon,
              onOpenSermon: _openFeaturedSermon,
              location: appState.activeLocation!,
              todaysPrayerTime: appState.todaysPrayerTime,
              tomorrowsPrayerTime: appState.tomorrowsPrayerTime,
              lastUpdateTime: appState.lastUpdateTime,
              isLoading: appState.isLoading,
              isRefreshing: appState.isRefreshing,
              errorMessage: appState.errorMessage,
              onRefresh: _refreshData,
              onGpsRefresh: _manualGpsRefresh,
              onSettingsTap: _navigateToSettings,
              onCalendarTap: _openCalendar,
              onLocationTap: _navigateToLocationList,
            );
          },
        ),
        const RemindersScreen(),
        ToolsScreen(
          onOpenCalendar: _openCalendar,
          onFindMosques: _findMosques,
          onOpenSermons: _openSermons,
        ),
      ],
    );
  }
}
