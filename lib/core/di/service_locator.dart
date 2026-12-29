import 'dart:io';

import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';
import '../../features/daily_content/data/daily_content_api.dart';
import '../../features/daily_content/domain/daily_content_repository.dart';
import '../../features/location/data/gps_location_service.dart';
import '../../features/sermons/data/sermons_api.dart';
import '../../features/sermons/domain/sermon_repository.dart';
import '../../features/location/data/places_api.dart';
import '../../features/prayer_times/data/diyanet_provider.dart';
import '../../features/prayer_times/data/sqlite_storage.dart';
import '../../features/prayer_times/domain/prayer_times_repository.dart';
import '../../features/prayer_times/domain/offline_state_manager.dart';
import '../../features/location/domain/location_migration_service.dart';
import '../../features/location/domain/location_repository.dart';
import '../../features/location/domain/location_service.dart';
import '../../features/location/domain/location_monitor_service.dart';
import '../../features/notifications/data/flutter_local_notification_service.dart';
import '../../features/notifications/domain/notification_scheduler.dart';
import '../../features/notifications/domain/notification_settings_manager.dart';
import '../../features/notifications/domain/skip_manager.dart';
import '../../features/home_widget/data/home_widget_publisher.dart';
import '../interfaces/alarm_service.dart';
import '../../features/alarms/data/native_alarm_service.dart';
import '../../features/alarms/domain/alarm_scheduler.dart';
import '../../features/alarms/domain/mission_coordinator.dart';
import '../../features/alarms/domain/alarms_manager.dart';
import '../../features/permissions/domain/permission_setup.dart';
import '../interfaces/prayer_time_provider.dart';
import '../interfaces/local_storage.dart';
import '../interfaces/notification_service.dart';
import '../interfaces/widget_publisher.dart';
import '../services/timezone_service.dart';
import '../services/camera_permission_service.dart';
import '../services/device_settings_service.dart';
import '../services/exact_alarm_service.dart';
import '../theme/theme_controller.dart';
import '../utils/app_logger.dart';
import '../../presentation/services/nearby_mosques_launcher.dart';
import '../../presentation/services/reminder_rescheduler.dart';
import '../../features/notifications/domain/quiet_phone_scheduler.dart';

class ServiceLocator {
  static final ServiceLocator _instance = ServiceLocator._internal();
  factory ServiceLocator() => _instance;
  ServiceLocator._internal();

  final Map<Type, dynamic> _services = {};

  T get<T>() {
    if (!_services.containsKey(T)) {
      throw Exception('Service of type $T not registered');
    }
    return _services[T] as T;
  }

  void register<T>(T service) {
    _services[T] = service;
  }

  bool isRegistered<T>() {
    return _services.containsKey(T);
  }

  Future<void> initialize() async {
    final logger = AppLogger();
    logger.debug('ServiceLocator: Starting initialization');

    logger.debug('Initializing TimezoneService');
    final timezoneService = TimezoneService.instance;
    await timezoneService.initialize();
    register<TimezoneService>(timezoneService);
    logger.debug('TimezoneService registered');

    logger.debug('Initializing HTTP Client');
    final httpClient = http.Client();
    register<http.Client>(httpClient);
    logger.debug('HTTP Client registered');

    logger.debug('Initializing Local Storage (SQLite)');
    final localStorage = SqliteStorage();
    register<LocalStorage>(localStorage);
    logger.debug('Local Storage registered');

    final placesApi = PlacesApi(client: httpClient);
    register<PlacesApi>(placesApi);
    final gpsLocationService = GpsLocationService(api: placesApi);
    register<GpsLocationService>(gpsLocationService);
    register<NearbyMosquesLauncher>(
      NearbyMosquesLauncher(
        storage: localStorage,
        isIOS: Platform.isIOS,
        osVersion: Platform.operatingSystemVersion,
        canOpen: canLaunchUrl,
        open: (uri) => launchUrl(uri, mode: LaunchMode.externalApplication),
      ),
    );
    register<SermonRepository>(
      SermonRepository(
        api: SermonsApi(client: httpClient),
        storage: localStorage,
      ),
    );
    register<DailyContentRepository>(
      DailyContentRepository(
        api: DailyContentApi(client: httpClient),
        storage: localStorage,
      ),
    );

    // Sağlayıcı ETag'leri depoda tutar; depo önce kurulur.
    logger.debug('Initializing Prayer Time Provider (Diyanet / vakit-api)');
    final PrayerTimeProvider prayerTimeProvider = DiyanetProvider(
      client: httpClient,
      storage: localStorage,
    );
    register<PrayerTimeProvider>(prayerTimeProvider);
    logger.debug('Prayer Time Provider registered');

    final prayerTimesRepository = PrayerTimesRepository(
      provider: prayerTimeProvider,
      storage: localStorage,
    );
    register<PrayerTimesRepository>(prayerTimesRepository);

    final offlineStateManager = OfflineStateManager(storage: localStorage);
    register<OfflineStateManager>(offlineStateManager);

    final locationRepository = LocationRepository(
      storage: localStorage,
      clearPrayerCache: prayerTimesRepository.clearCacheForLocation,
    );
    register<LocationRepository>(locationRepository);

    register<LocationMigrationService>(
      LocationMigrationService(
        storage: localStorage,
        api: placesApi,
        clearPrayerCache: prayerTimesRepository.clearCacheForLocation,
      ),
    );

    final notificationService = FlutterLocalNotificationService();
    await notificationService.init();
    register<NotificationService>(notificationService);

    final locationService = LocationService(
      locationRepository: locationRepository,
      prayerTimesRepository: prayerTimesRepository,
      notificationService: notificationService,
    );
    register<LocationService>(locationService);

    final notificationScheduler = NotificationScheduler(
      notificationService: notificationService,
      storage: localStorage,
    );
    register<NotificationScheduler>(notificationScheduler);

    final notificationSettingsManager = NotificationSettingsManager(
      storage: localStorage,
    );
    register<NotificationSettingsManager>(notificationSettingsManager);

    final locationMonitorService = LocationMonitorService(
      locationRepository: locationRepository,
      gps: gpsLocationService,
    );
    register<LocationMonitorService>(locationMonitorService);

    register<ExactAlarmService>(ExactAlarmService());

    // Gorunum tercihleri acilista okunur; ilk frame dogru palette cizilsin.
    // AlarmScheduler'dan once kuruluyor: calar ekranin paleti bu tercihlere
    // uyuyor.
    // Widget iOS ve Android'de var; diğer platformlarda yayınlama no-op.
    // ThemeController'dan önce kuruluyor: görünüm tercihi widget'a da gidiyor.
    final WidgetPublisher widgetPublisher = Platform.isIOS || Platform.isAndroid
        ? HomeWidgetPublisher(logger: logger)
        : const NoopWidgetPublisher();
    register<WidgetPublisher>(widgetPublisher);

    final themeController = ThemeController(
      storage: localStorage,
      widgetPublisher: widgetPublisher,
      logger: logger,
    );
    await themeController.load();
    register<ThemeController>(themeController);
    logger.debug('ThemeController registered');

    final AlarmService alarmService = NativeAlarmService();
    register<AlarmService>(alarmService);
    final alarmScheduler = AlarmScheduler(
      alarmService: alarmService,
      storage: localStorage,
      appearance: () => themeController.alarmAppearance,
    );
    register<AlarmScheduler>(alarmScheduler);
    register<AlarmsManager>(AlarmsManager(scheduler: alarmScheduler));
    register<MissionCoordinator>(
      MissionCoordinator(alarmService: alarmService, storage: localStorage),
    );

    final deviceSettings = DeviceSettingsService();
    register<DeviceSettingsService>(deviceSettings);
    register<CameraPermissionService>(
      CameraPermissionService(openAppSettings: Geolocator.openAppSettings),
    );
    register<PermissionSetup>(
      PermissionSetup(
        storage: localStorage,
        notificationService: get<NotificationService>(),
        alarmService: alarmService,
        exactAlarmService: get<ExactAlarmService>(),
        device: deviceSettings,
        openAppSettings: Geolocator.openAppSettings,
        isAndroid: Platform.isAndroid,
      ),
    );
    // Sessiz pencerelerde telefonu Rahatsız Etme'ye alma planı (Android).
    final quietPhoneScheduler = QuietPhoneScheduler(
      storage: localStorage,
      send: deviceSettings.setQuietSchedule,
    );
    register<QuietPhoneScheduler>(quietPhoneScheduler);

    register<ReminderRescheduler>(
      ReminderRescheduler(
        notificationScheduler: notificationScheduler,
        alarmScheduler: alarmScheduler,
        quietPhoneScheduler: quietPhoneScheduler,
      ),
    );

    register<SkipManager>(SkipManager(storage: localStorage));
  }

  Future<void> dispose() async {
    final httpClient = get<http.Client>();
    httpClient.close();
    _services.clear();
  }
}
