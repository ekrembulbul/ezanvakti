import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('tr'),
  ];

  /// No description provided for @imsakiyeTitle.
  ///
  /// In tr, this message translates to:
  /// **'İmsakiye'**
  String get imsakiyeTitle;

  /// No description provided for @imsakiyeSources.
  ///
  /// In tr, this message translates to:
  /// **'Ay tarihleri: Diyanet • Vakitler: Aladhan (seçili yöntem ve düzeltmeler)'**
  String get imsakiyeSources;

  /// No description provided for @imsakiyeIncomplete.
  ///
  /// In tr, this message translates to:
  /// **'Ayın tüm vakitleri yüklenemedi. İnternet bağlantınızı kontrol edip yeniden deneyin.'**
  String get imsakiyeIncomplete;

  /// No description provided for @imsakiyeLoadFailed.
  ///
  /// In tr, this message translates to:
  /// **'İmsakiye yüklenemedi. İnternet bağlantınızı kontrol edip yeniden deneyin.'**
  String get imsakiyeLoadFailed;

  /// No description provided for @imsakiyeRefreshFailed.
  ///
  /// In tr, this message translates to:
  /// **'Yenileme başarısız. Aynı konum ve ayarın önceki tam ay verisi gösteriliyor.'**
  String get imsakiyeRefreshFailed;

  /// No description provided for @imsakiyeIftar.
  ///
  /// In tr, this message translates to:
  /// **'İftar'**
  String get imsakiyeIftar;

  /// No description provided for @imsakiyePeriod.
  ///
  /// In tr, this message translates to:
  /// **'Ramazan dönemi'**
  String get imsakiyePeriod;

  /// Namaz vakti adı
  ///
  /// In tr, this message translates to:
  /// **'İmsak'**
  String get prayerFajr;

  /// Namaz vakti adı
  ///
  /// In tr, this message translates to:
  /// **'Güneş'**
  String get prayerSunrise;

  /// Namaz vakti adı
  ///
  /// In tr, this message translates to:
  /// **'Öğle'**
  String get prayerDhuhr;

  /// Namaz vakti adı
  ///
  /// In tr, this message translates to:
  /// **'İkindi'**
  String get prayerAsr;

  /// Namaz vakti adı
  ///
  /// In tr, this message translates to:
  /// **'Akşam'**
  String get prayerMaghrib;

  /// Namaz vakti adı
  ///
  /// In tr, this message translates to:
  /// **'Yatsı'**
  String get prayerIsha;

  /// Alt gezinme
  ///
  /// In tr, this message translates to:
  /// **'Vakitler'**
  String get navPrayerTimes;

  /// Alt gezinme
  ///
  /// In tr, this message translates to:
  /// **'Takvim'**
  String get navCalendar;

  /// Alt gezinme
  ///
  /// In tr, this message translates to:
  /// **'Hatırlatıcılar'**
  String get navReminders;

  /// Alt gezinme
  ///
  /// In tr, this message translates to:
  /// **'Araçlar'**
  String get navTools;

  /// Düğme
  ///
  /// In tr, this message translates to:
  /// **'Vazgeç'**
  String get actionCancel;

  /// Düğme
  ///
  /// In tr, this message translates to:
  /// **'Kaydet'**
  String get actionSave;

  /// Düğme
  ///
  /// In tr, this message translates to:
  /// **'Sil'**
  String get actionDelete;

  /// Düğme
  ///
  /// In tr, this message translates to:
  /// **'Tamam'**
  String get actionOk;

  /// Düğme
  ///
  /// In tr, this message translates to:
  /// **'Geri al'**
  String get actionUndo;

  /// Düğme
  ///
  /// In tr, this message translates to:
  /// **'Paylaş'**
  String get actionShare;

  /// Düğme
  ///
  /// In tr, this message translates to:
  /// **'Kopyala'**
  String get actionCopy;

  /// Düğme
  ///
  /// In tr, this message translates to:
  /// **'Sıfırla'**
  String get actionReset;

  /// Hata ekranindaki tekrar dene dugmesi.
  ///
  /// In tr, this message translates to:
  /// **'Yeniden Dene'**
  String get actionRetry;

  /// Ekran başlığı
  ///
  /// In tr, this message translates to:
  /// **'Ayarlar'**
  String get settingsTitle;

  /// Bölüm başlığı
  ///
  /// In tr, this message translates to:
  /// **'Genel'**
  String get settingsGeneral;

  /// Bölüm başlığı
  ///
  /// In tr, this message translates to:
  /// **'Görünüm'**
  String get settingsAppearance;

  /// Bölüm başlığı
  ///
  /// In tr, this message translates to:
  /// **'Bilgi'**
  String get settingsInfo;

  /// Bölüm başlığı
  ///
  /// In tr, this message translates to:
  /// **'Bildirim ve ses'**
  String get settingsNotificationsAndSound;

  /// Ayar satırı
  ///
  /// In tr, this message translates to:
  /// **'Konum'**
  String get settingsLocation;

  /// Ayar satırı
  ///
  /// In tr, this message translates to:
  /// **'Veri kaynağı'**
  String get settingsDataSource;

  /// Ayar satırı
  ///
  /// In tr, this message translates to:
  /// **'Gizlilik'**
  String get settingsPrivacy;

  /// Ayar satırı
  ///
  /// In tr, this message translates to:
  /// **'Saat biçimi'**
  String get settingsTimeFormat;

  /// Ayar satırı
  ///
  /// In tr, this message translates to:
  /// **'Sessiz vakitler'**
  String get settingsQuietWindows;

  /// Saat biçimi seçeneği
  ///
  /// In tr, this message translates to:
  /// **'Sistem'**
  String get timeFormatSystem;

  /// Saat biçimi seçeneği
  ///
  /// In tr, this message translates to:
  /// **'24 saat'**
  String get timeFormat24;

  /// Saat biçimi seçeneği
  ///
  /// In tr, this message translates to:
  /// **'12 saat'**
  String get timeFormat12;

  /// Ayar satırı
  ///
  /// In tr, this message translates to:
  /// **'Konumu otomatik izle'**
  String get settingsAutoLocation;

  /// Ayar açıklaması
  ///
  /// In tr, this message translates to:
  /// **'Şehir değişince vakitler kendiliğinden güncellenir.'**
  String get settingsAutoLocationHint;

  /// Ekran başlığı
  ///
  /// In tr, this message translates to:
  /// **'Araçlar'**
  String get toolsTitle;

  /// Bölüm başlığı
  ///
  /// In tr, this message translates to:
  /// **'Takvim'**
  String get toolsCalendarSection;

  /// Araç adı
  ///
  /// In tr, this message translates to:
  /// **'Vakit takvimi'**
  String get toolsCalendar;

  /// Araç açıklaması
  ///
  /// In tr, this message translates to:
  /// **'Aylık vakitler ve imsakiye'**
  String get toolsCalendarHint;

  /// Bölüm başlığı
  ///
  /// In tr, this message translates to:
  /// **'Yön'**
  String get toolsDirection;

  /// Bölüm başlığı
  ///
  /// In tr, this message translates to:
  /// **'Takip'**
  String get toolsTracking;

  /// Araç adı
  ///
  /// In tr, this message translates to:
  /// **'Kıble'**
  String get toolsQibla;

  /// Araç açıklaması
  ///
  /// In tr, this message translates to:
  /// **'Kâbe yönünü pusulayla bul'**
  String get toolsQiblaHint;

  /// Araç adı
  ///
  /// In tr, this message translates to:
  /// **'Namaz takibi'**
  String get toolsPrayerTracking;

  /// Araç açıklaması
  ///
  /// In tr, this message translates to:
  /// **'Kıldıklarını işaretle, kazanı say'**
  String get toolsPrayerTrackingHint;

  /// Araç adı
  ///
  /// In tr, this message translates to:
  /// **'Zikirmatik'**
  String get toolsDhikr;

  /// Araç açıklaması
  ///
  /// In tr, this message translates to:
  /// **'Hedefli sayaç'**
  String get toolsDhikrHint;

  /// Alt bilgi
  ///
  /// In tr, this message translates to:
  /// **'Kıble, takvim, takip ve zikirmatik cihazında çalışır. Hutbeler sunucumuzdan gelir; cami araması harita uygulamanda açılır.'**
  String get toolsPrivacyNote;

  /// Ekran başlığı
  ///
  /// In tr, this message translates to:
  /// **'Kıble'**
  String get qiblaTitle;

  /// Açı açıklaması
  ///
  /// In tr, this message translates to:
  /// **'Kuzeyden sağa doğru'**
  String get qiblaFromNorth;

  /// Boş durum başlığı
  ///
  /// In tr, this message translates to:
  /// **'Konum gerekiyor'**
  String get qiblaNeedsLocation;

  /// Boş durum açıklaması
  ///
  /// In tr, this message translates to:
  /// **'Kıble yönü için önce bir konum seç ya da GPS ile bul.'**
  String get qiblaNeedsLocationHint;

  /// Durum metni
  ///
  /// In tr, this message translates to:
  /// **'Pusula bekleniyor…'**
  String get qiblaWaiting;

  /// Kalibrasyon uyarısı
  ///
  /// In tr, this message translates to:
  /// **'Pusula kalibrasyon istiyor. Telefonu havada sekiz çizerek birkaç saniye hareket ettir.'**
  String get qiblaCalibrate;

  /// Hizalandı bildirimi
  ///
  /// In tr, this message translates to:
  /// **'Kıbleye dönüksün'**
  String get qiblaAligned;

  /// Yön talimatı
  ///
  /// In tr, this message translates to:
  /// **'{degrees}° sağa dön'**
  String qiblaTurnRight(Object degrees);

  /// Yön talimatı
  ///
  /// In tr, this message translates to:
  /// **'{degrees}° sola dön'**
  String qiblaTurnLeft(Object degrees);

  /// Ekran başlığı
  ///
  /// In tr, this message translates to:
  /// **'Namaz takibi'**
  String get trackingTitle;

  /// Bölüm başlığı
  ///
  /// In tr, this message translates to:
  /// **'Son 7 gün'**
  String get trackingLastDays;

  /// Bölüm başlığı
  ///
  /// In tr, this message translates to:
  /// **'Kaza sayacı'**
  String get trackingQadaCounter;

  /// Durum etiketi
  ///
  /// In tr, this message translates to:
  /// **'Kıldım'**
  String get trackingDone;

  /// Durum etiketi
  ///
  /// In tr, this message translates to:
  /// **'Kaza'**
  String get trackingQada;

  /// Durum etiketi
  ///
  /// In tr, this message translates to:
  /// **'Boş'**
  String get trackingEmpty;

  /// Ekran başlığı
  ///
  /// In tr, this message translates to:
  /// **'Zikirmatik'**
  String get dhikrTitle;

  /// Ayar satırı
  ///
  /// In tr, this message translates to:
  /// **'Hedef'**
  String get dhikrTarget;

  /// Yönerge
  ///
  /// In tr, this message translates to:
  /// **'Saymak için ekrana dokun'**
  String get dhikrTapToCount;

  /// İlerleme metni
  ///
  /// In tr, this message translates to:
  /// **'Hedefe {remaining} · Tur {laps}'**
  String dhikrProgress(Object remaining, Object laps);

  /// Günlük toplam
  ///
  /// In tr, this message translates to:
  /// **'Bugün toplam {count}'**
  String dhikrTodayTotal(Object count);

  /// Diyalog başlığı
  ///
  /// In tr, this message translates to:
  /// **'Sayacı sıfırla'**
  String get dhikrResetTitle;

  /// Diyalog gövdesi
  ///
  /// In tr, this message translates to:
  /// **'Bugünkü zikir sayısı silinecek.'**
  String get dhikrResetBody;

  /// Bildirim gövdesi
  ///
  /// In tr, this message translates to:
  /// **'{prayer} vakti girdi'**
  String notificationPrayerNow(Object prayer);

  /// Bildirim başlığı
  ///
  /// In tr, this message translates to:
  /// **'{prayer} vakti yaklaşıyor'**
  String notificationPrayerSoon(Object prayer);

  /// Bildirim gövdesi
  ///
  /// In tr, this message translates to:
  /// **'{prayer} vaktine {minutes} dakika kaldı'**
  String notificationMinutesLeft(Object prayer, Object minutes);

  /// Türetilmiş vakit bildirimi
  ///
  /// In tr, this message translates to:
  /// **'{name} yaklaşıyor'**
  String notificationDerivedSoon(Object name);

  /// Türetilmiş vakit bildirimi
  ///
  /// In tr, this message translates to:
  /// **'{name} vaktine {minutes} dakika kaldı'**
  String notificationDerivedMinutesLeft(Object name, Object minutes);

  /// Dini gün bildirimi
  ///
  /// In tr, this message translates to:
  /// **'{name} bugün. Tarih hesaplanmıştır; Diyanet takvimiyle bir gün farklı olabilir.'**
  String religiousDayTodayEstimated(Object name);

  /// Dini gün bildirimi
  ///
  /// In tr, this message translates to:
  /// **'{name} bugün.'**
  String religiousDayToday(Object name);

  /// Dini gün bildirimi
  ///
  /// In tr, this message translates to:
  /// **'{name} yarın'**
  String religiousDayTomorrowTitle(Object name);

  /// Dini gün bildirimi
  ///
  /// In tr, this message translates to:
  /// **'{name} yarın idrak edilecek.'**
  String religiousDayTomorrowBody(Object name);

  /// Türetilmiş vakit
  ///
  /// In tr, this message translates to:
  /// **'İşrak'**
  String get derivedIshraq;

  /// Türetilmiş vakit
  ///
  /// In tr, this message translates to:
  /// **'Kerahat (zeval)'**
  String get derivedIstiwa;

  /// Türetilmiş vakit
  ///
  /// In tr, this message translates to:
  /// **'Kerahat (akşam öncesi)'**
  String get derivedPreMaghrib;

  /// Türetilmiş vakit
  ///
  /// In tr, this message translates to:
  /// **'Gece yarısı'**
  String get derivedMidnight;

  /// Türetilmiş vakit
  ///
  /// In tr, this message translates to:
  /// **'Gecenin son üçte biri'**
  String get derivedLastThird;

  /// Türetilmiş vakit açıklaması
  ///
  /// In tr, this message translates to:
  /// **'Güneşten sonra kerahat biter'**
  String get derivedIshraqHint;

  /// Türetilmiş vakit açıklaması
  ///
  /// In tr, this message translates to:
  /// **'Öğleden önceki kerahat başlar'**
  String get derivedIstiwaHint;

  /// Türetilmiş vakit açıklaması
  ///
  /// In tr, this message translates to:
  /// **'Akşamdan önceki kerahat başlar'**
  String get derivedPreMaghribHint;

  /// Türetilmiş vakit açıklaması
  ///
  /// In tr, this message translates to:
  /// **'Şer\'i gecenin ortası'**
  String get derivedMidnightHint;

  /// Türetilmiş vakit açıklaması
  ///
  /// In tr, this message translates to:
  /// **'Teheccüd vakti başlar'**
  String get derivedLastThirdHint;

  /// Ekran başlığı
  ///
  /// In tr, this message translates to:
  /// **'Hatırlatıcılar'**
  String get remindersTitle;

  /// Segment
  ///
  /// In tr, this message translates to:
  /// **'Bildirimler'**
  String get remindersNotifications;

  /// Segment
  ///
  /// In tr, this message translates to:
  /// **'Alarmlar'**
  String get remindersAlarms;

  /// Boş durum
  ///
  /// In tr, this message translates to:
  /// **'Henüz bildirim yok'**
  String get remindersNoNotifications;

  /// Boş durum
  ///
  /// In tr, this message translates to:
  /// **'Namaz vakitlerinde hatırlatma almak için\nbildirim ekleyin.'**
  String get remindersNoNotificationsHint;

  /// Boş durum
  ///
  /// In tr, this message translates to:
  /// **'Henüz alarm yok'**
  String get remindersNoAlarms;

  /// Boş durum
  ///
  /// In tr, this message translates to:
  /// **'Sabit saatli veya vakte göre alarm ekle'**
  String get remindersNoAlarmsHint;

  /// Bölüm başlığı
  ///
  /// In tr, this message translates to:
  /// **'{count} hatırlatma'**
  String remindersCount(Object count);

  /// Bölüm başlığı
  ///
  /// In tr, this message translates to:
  /// **'{count} alarm'**
  String remindersAlarmCount(Object count);

  /// Düğme
  ///
  /// In tr, this message translates to:
  /// **'Cuma namazı hatırlatıcısı ekle'**
  String get remindersAddFriday;

  /// Hazır şablon etiketi
  ///
  /// In tr, this message translates to:
  /// **'Cuma namazı'**
  String get reminderFridayLabel;

  /// Bildirim satırı
  ///
  /// In tr, this message translates to:
  /// **'Tam vaktinde'**
  String get reminderOnTime;

  /// Bildirim satırı
  ///
  /// In tr, this message translates to:
  /// **'{minutes} dk önce'**
  String reminderMinutesBefore(Object minutes);

  /// Durum
  ///
  /// In tr, this message translates to:
  /// **'Yalnızca bu sefer atlanacak'**
  String get reminderSkippedOnce;

  /// Durum
  ///
  /// In tr, this message translates to:
  /// **'Kapalı'**
  String get reminderOff;

  /// Hata durumu
  ///
  /// In tr, this message translates to:
  /// **'Kurulamadı — düzenleyip kaydederek yeniden dene'**
  String get reminderScheduleFailed;

  /// Ekran başlığı
  ///
  /// In tr, this message translates to:
  /// **'Sessiz vakitler'**
  String get quietTitle;

  /// Açıklama
  ///
  /// In tr, this message translates to:
  /// **'Seçtiğin vaktin çevresinde ezan bildirimleri sessiz gelir ya da hiç gelmez. Alarmların bundan etkilenmez.'**
  String get quietIntro;

  /// Bölüm başlığı
  ///
  /// In tr, this message translates to:
  /// **'Cuma namazı'**
  String get quietFridaySection;

  /// Ayar
  ///
  /// In tr, this message translates to:
  /// **'Cuma namazında sessiz'**
  String get quietFridayTitle;

  /// Ayar açıklaması
  ///
  /// In tr, this message translates to:
  /// **'Cuma öğle vaktinin çevresinde bildirimler susar. Süreleri değiştirebilir ya da tamamen kapatabilirsin.'**
  String get quietFridayHint;

  /// Bölüm başlığı
  ///
  /// In tr, this message translates to:
  /// **'Diğer vakitler'**
  String get quietCustomSection;

  /// Boş durum
  ///
  /// In tr, this message translates to:
  /// **'Henüz başka sessiz vakit yok.'**
  String get quietNoCustom;

  /// Düğme
  ///
  /// In tr, this message translates to:
  /// **'Sessiz vakit ekle'**
  String get quietAddWindow;

  /// Ayar
  ///
  /// In tr, this message translates to:
  /// **'Vakitten önce'**
  String get quietMinutesBefore;

  /// Ayar
  ///
  /// In tr, this message translates to:
  /// **'Vakitten sonra'**
  String get quietMinutesAfter;

  /// Düzenleme panelinde bildirim seçiminin bölüm etiketi
  ///
  /// In tr, this message translates to:
  /// **'Bildirimler'**
  String get quietModeLabel;

  /// Seçenek
  ///
  /// In tr, this message translates to:
  /// **'Sessiz gelsin'**
  String get quietModeSilent;

  /// Seçenek açıklaması
  ///
  /// In tr, this message translates to:
  /// **'Bildirim görünür, ses çalmaz'**
  String get quietModeSilentHint;

  /// Seçenek
  ///
  /// In tr, this message translates to:
  /// **'Hiç gelmesin'**
  String get quietModeSkip;

  /// Seçenek açıklaması
  ///
  /// In tr, this message translates to:
  /// **'Bildirim hiç planlanmaz'**
  String get quietModeSkipHint;

  /// Özet
  ///
  /// In tr, this message translates to:
  /// **'{before} dk önce – {after} dk sonra'**
  String quietWindowSummary(Object before, Object after);

  /// Ayar
  ///
  /// In tr, this message translates to:
  /// **'Vakit'**
  String get quietPrayerLabel;

  /// Ayar
  ///
  /// In tr, this message translates to:
  /// **'Yeni bildirim sesi'**
  String get prefsNewSound;

  /// Ses seçeneği
  ///
  /// In tr, this message translates to:
  /// **'Sistem sesi'**
  String get soundSystem;

  /// Ses açıklaması
  ///
  /// In tr, this message translates to:
  /// **'Cihazın varsayılan bildirim sesi'**
  String get soundSystemHint;

  /// Ses seçeneği
  ///
  /// In tr, this message translates to:
  /// **'Kısa uyarı'**
  String get soundBeep;

  /// Ses açıklaması
  ///
  /// In tr, this message translates to:
  /// **'Uygulamanın kendi kısa tonu'**
  String get soundBeepHint;

  /// Ses seçeneği
  ///
  /// In tr, this message translates to:
  /// **'Sessiz'**
  String get soundSilent;

  /// Ses açıklaması
  ///
  /// In tr, this message translates to:
  /// **'Bildirim görünür, ses çalmaz'**
  String get soundSilentHint;

  /// Ayar
  ///
  /// In tr, this message translates to:
  /// **'Odak modunda göster'**
  String get prefsShowInFocus;

  /// Ayar açıklaması
  ///
  /// In tr, this message translates to:
  /// **'Bildirimler Odak açıkken özete düşmez. Telefonun sessiz anahtarını delmez.'**
  String get prefsShowInFocusHint;

  /// Ayar
  ///
  /// In tr, this message translates to:
  /// **'Dini günler'**
  String get prefsReligiousDays;

  /// Ayar açıklaması
  ///
  /// In tr, this message translates to:
  /// **'Kandil, bayram ve mübarek günlerde akşam vakti hatırlatır. Tarihler hicri takvimden hesaplanır; Diyanet takvimiyle bir gün farklı olabilir.'**
  String get prefsReligiousDaysHint;

  /// Ayar
  ///
  /// In tr, this message translates to:
  /// **'Bir gün önce de hatırlat'**
  String get prefsReligiousDayEve;

  /// Ayar açıklaması
  ///
  /// In tr, this message translates to:
  /// **'Öğle vaktinde \"yarın\" bildirimi gönderir.'**
  String get prefsReligiousDayEveHint;

  /// Ekran başlığı
  ///
  /// In tr, this message translates to:
  /// **'Alarm ekle'**
  String get alarmAdd;

  /// Ekran başlığı
  ///
  /// In tr, this message translates to:
  /// **'Alarmı düzenle'**
  String get alarmEdit;

  /// Alarm türü
  ///
  /// In tr, this message translates to:
  /// **'Sabit saat'**
  String get alarmFixedTime;

  /// Alarm türü
  ///
  /// In tr, this message translates to:
  /// **'Vakte göre'**
  String get alarmAnchored;

  /// Bölüm
  ///
  /// In tr, this message translates to:
  /// **'Tekrar'**
  String get alarmRepeat;

  /// Bölüm
  ///
  /// In tr, this message translates to:
  /// **'Etiket'**
  String get alarmLabel;

  /// Alan ipucu
  ///
  /// In tr, this message translates to:
  /// **'Örn. Sahur'**
  String get alarmLabelHint;

  /// Ayar
  ///
  /// In tr, this message translates to:
  /// **'Ses'**
  String get alarmSound;

  /// Ses seçeneği
  ///
  /// In tr, this message translates to:
  /// **'Varsayılan'**
  String get alarmSoundDefault;

  /// Ses seçeneği
  ///
  /// In tr, this message translates to:
  /// **'Özel ses'**
  String get alarmSoundCustom;

  /// Ses seçeneği
  ///
  /// In tr, this message translates to:
  /// **'Cihazdan ses seç…'**
  String get alarmSoundPick;

  /// Bilgi notu
  ///
  /// In tr, this message translates to:
  /// **'Alarm, Zil Sesi ve Uyarılar ses seviyesiyle çalar.'**
  String get alarmSoundVolumeNote;

  /// Ayar
  ///
  /// In tr, this message translates to:
  /// **'Titreşim'**
  String get alarmVibrate;

  /// Ayar
  ///
  /// In tr, this message translates to:
  /// **'Ses yavaşça yükselsin'**
  String get alarmFadeIn;

  /// Ayar aciklamasi
  ///
  /// In tr, this message translates to:
  /// **'Alarm kısık başlar, birkaç saniyede tam sese çıkar.'**
  String get alarmFadeInHint;

  /// Ayar
  ///
  /// In tr, this message translates to:
  /// **'Ertele'**
  String get alarmSnooze;

  /// Ayar
  ///
  /// In tr, this message translates to:
  /// **'Erteleme sayısı'**
  String get alarmSnoozeCount;

  /// Seçenek
  ///
  /// In tr, this message translates to:
  /// **'Sınırsız'**
  String get alarmSnoozeUnlimited;

  /// Seçenek
  ///
  /// In tr, this message translates to:
  /// **'{count} kez'**
  String alarmSnoozeTimes(Object count);

  /// Ayar
  ///
  /// In tr, this message translates to:
  /// **'Kapatma görevi'**
  String get alarmMission;

  /// Alt sayfa başlığı
  ///
  /// In tr, this message translates to:
  /// **'Alarmı nasıl kapatacaksın?'**
  String get alarmMissionQuestion;

  /// Görev
  ///
  /// In tr, this message translates to:
  /// **'Görev yok'**
  String get missionNone;

  /// Görev açıklaması
  ///
  /// In tr, this message translates to:
  /// **'Kaydırarak doğrudan kapanır'**
  String get missionNoneHint;

  /// Görev
  ///
  /// In tr, this message translates to:
  /// **'Matematik'**
  String get missionMath;

  /// Görev açıklaması
  ///
  /// In tr, this message translates to:
  /// **'Soruları çözmeden kapanmaz'**
  String get missionMathHint;

  /// Görev
  ///
  /// In tr, this message translates to:
  /// **'Sallama'**
  String get missionShake;

  /// Görev açıklaması
  ///
  /// In tr, this message translates to:
  /// **'Telefonu sallayarak kapatılır'**
  String get missionShakeHint;

  /// Görev
  ///
  /// In tr, this message translates to:
  /// **'QR okutma'**
  String get missionQr;

  /// Görev açıklaması
  ///
  /// In tr, this message translates to:
  /// **'Kayıtlı kodu okutmadan kapanmaz'**
  String get missionQrHint;

  /// Matematik görevi zorluk satırı
  ///
  /// In tr, this message translates to:
  /// **'Zorluk'**
  String get missionLevel;

  /// No description provided for @missionLevelEasy.
  ///
  /// In tr, this message translates to:
  /// **'Kolay'**
  String get missionLevelEasy;

  /// No description provided for @missionLevelMedium.
  ///
  /// In tr, this message translates to:
  /// **'Orta'**
  String get missionLevelMedium;

  /// No description provided for @missionLevelHard.
  ///
  /// In tr, this message translates to:
  /// **'Zor'**
  String get missionLevelHard;

  /// No description provided for @missionLevelExtreme.
  ///
  /// In tr, this message translates to:
  /// **'Ekstrem'**
  String get missionLevelExtreme;

  /// No description provided for @missionLevelEasyHint.
  ///
  /// In tr, this message translates to:
  /// **'1 soru · toplama, çıkarma'**
  String get missionLevelEasyHint;

  /// No description provided for @missionLevelMediumHint.
  ///
  /// In tr, this message translates to:
  /// **'2 soru · iki haneli toplama, çıkarma'**
  String get missionLevelMediumHint;

  /// No description provided for @missionLevelHardHint.
  ///
  /// In tr, this message translates to:
  /// **'3 soru · iki haneli × tek haneli çarpma'**
  String get missionLevelHardHint;

  /// No description provided for @missionLevelExtremeHint.
  ///
  /// In tr, this message translates to:
  /// **'3 soru · iki haneli × iki haneli çarpma'**
  String get missionLevelExtremeHint;

  /// Ara ekranda seviyesiz görev özeti (sallama, QR).
  ///
  /// In tr, this message translates to:
  /// **'{mission} · {seconds} sn'**
  String stopMissionSummaryPlain(String mission, int seconds);

  /// Tekrar
  ///
  /// In tr, this message translates to:
  /// **'Her gün'**
  String get alarmEveryDay;

  /// Tekrar
  ///
  /// In tr, this message translates to:
  /// **'Hafta içi'**
  String get alarmWeekdays;

  /// Tekrar
  ///
  /// In tr, this message translates to:
  /// **'Hafta sonu'**
  String get alarmWeekend;

  /// Tekrar: tek seferlik alarm; çalıp kendiliğinden kapanır. Sıradaki çalışı atlayan "Yalnızca bu sefer" eyleminden ayrıdır
  ///
  /// In tr, this message translates to:
  /// **'Bir kez'**
  String get alarmRepeatOnce;

  /// Tek seferlik alarmın ne zaman çalacağı (düzenleme ekranı). day: bugün/yarın/gün adı/tarih, time: saat
  ///
  /// In tr, this message translates to:
  /// **'Yalnız {day} {time} için kurulur, çaldıktan sonra kendiliğinden kapanır.'**
  String alarmRepeatOnceHint(String day, String time);

  /// Kopyalanan alarmin etiketi.
  ///
  /// In tr, this message translates to:
  /// **'{label} (kopya)'**
  String alarmCopySuffix(String label);

  /// Menü
  ///
  /// In tr, this message translates to:
  /// **'Kopyala'**
  String get alarmDuplicate;

  /// Alarm düzenleme ekranının en altındaki silme düğmesi; onay sormaz, listede "Geri al" çıkar.
  ///
  /// In tr, this message translates to:
  /// **'Alarmı sil'**
  String get alarmDeleteAction;

  /// Hata
  ///
  /// In tr, this message translates to:
  /// **'Bir şeyler ters gitti'**
  String get errorGeneric;

  /// Ekran başlığı
  ///
  /// In tr, this message translates to:
  /// **'Vakit Takvimi'**
  String get calendarTitle;

  /// Düğme
  ///
  /// In tr, this message translates to:
  /// **'Takvimi paylaş'**
  String get calendarShare;

  /// Yükleme
  ///
  /// In tr, this message translates to:
  /// **'Takvim yükleniyor...'**
  String get calendarLoading;

  /// Hata
  ///
  /// In tr, this message translates to:
  /// **'Takvim görüntüsü oluşturulamadı'**
  String get calendarShareFailed;

  /// Alt başlık
  ///
  /// In tr, this message translates to:
  /// **'{count} gün'**
  String calendarDayCount(Object count);

  /// Vakit Takvimi ay çubuğundaki geri oku; ipucu ve erişilebilirlik etiketi.
  ///
  /// In tr, this message translates to:
  /// **'Önceki ay'**
  String get calendarPreviousMonth;

  /// Vakit Takvimi ay çubuğundaki ileri oku; ipucu ve erişilebilirlik etiketi.
  ///
  /// In tr, this message translates to:
  /// **'Sonraki ay'**
  String get calendarNextMonth;

  /// Sunucu seçili ayın yılını henüz yayımlamamışken (boş sonuç) tablo yerine gösterilir.
  ///
  /// In tr, this message translates to:
  /// **'Bu ayın vakitleri henüz yayımlanmadı.'**
  String get calendarMonthUnavailable;

  /// Kart başlığı
  ///
  /// In tr, this message translates to:
  /// **'SIRADAKİ'**
  String get upcomingNext;

  /// Satır başlığı
  ///
  /// In tr, this message translates to:
  /// **'{prayer} bildirimi'**
  String upcomingNotification(Object prayer);

  /// Gün etiketi; cümle içinde geçtiği için küçük harf
  ///
  /// In tr, this message translates to:
  /// **'yarın'**
  String get upcomingTomorrow;

  /// Gün etiketi; cümle içinde geçtiği için küçük harf
  ///
  /// In tr, this message translates to:
  /// **'bugün'**
  String get upcomingToday;

  /// Bildirim mesajı
  ///
  /// In tr, this message translates to:
  /// **'Bildirim eklendi'**
  String get snackNotificationAdded;

  /// Bildirim mesajı
  ///
  /// In tr, this message translates to:
  /// **'Bildirim güncellendi'**
  String get snackNotificationUpdated;

  /// Bildirim mesajı
  ///
  /// In tr, this message translates to:
  /// **'Bildirim silindi'**
  String get snackNotificationDeleted;

  /// Bildirim düzenleme ekranının en altındaki silme düğmesi; onay sormaz, listede "Geri al" çıkar.
  ///
  /// In tr, this message translates to:
  /// **'Bildirimi sil'**
  String get notificationDeleteAction;

  /// Hata mesajı
  ///
  /// In tr, this message translates to:
  /// **'Bu bildirim zaten mevcut'**
  String get snackNotificationExists;

  /// Bildirim mesajı
  ///
  /// In tr, this message translates to:
  /// **'Alarm silindi'**
  String get snackAlarmDeleted;

  /// Eylem
  ///
  /// In tr, this message translates to:
  /// **'Yalnızca bu sefer'**
  String get snackSkipOnce;

  /// Eylem
  ///
  /// In tr, this message translates to:
  /// **'Geri al'**
  String get snackUndo;

  /// Ekran başlığı
  ///
  /// In tr, this message translates to:
  /// **'Konum ekle'**
  String get locationAdd;

  /// Düğme
  ///
  /// In tr, this message translates to:
  /// **'Konumumu kullan'**
  String get locationUseGps;

  /// Paylaşım metni
  ///
  /// In tr, this message translates to:
  /// **'{location} · {period} namaz vakitleri'**
  String shareCaption(Object location, Object period);

  /// Sayaç etiketi
  ///
  /// In tr, this message translates to:
  /// **'İftara'**
  String get ramadanIftarCountdown;

  /// Sayaç etiketi
  ///
  /// In tr, this message translates to:
  /// **'Sahurun bitişine'**
  String get ramadanSuhoorCountdown;

  /// Gün etiketi
  ///
  /// In tr, this message translates to:
  /// **'Ramazan {day}. gün'**
  String ramadanDay(Object day);

  /// Ekran başlığı
  ///
  /// In tr, this message translates to:
  /// **'Ramazan İmsakiyesi'**
  String get ramadanCalendarTitle;

  /// Bölüm başlığı
  ///
  /// In tr, this message translates to:
  /// **'Oruç takibi'**
  String get ramadanFastingSection;

  /// Durum
  ///
  /// In tr, this message translates to:
  /// **'Tuttum'**
  String get ramadanFasted;

  /// Durum
  ///
  /// In tr, this message translates to:
  /// **'Kaza'**
  String get ramadanFastMissed;

  /// Durum
  ///
  /// In tr, this message translates to:
  /// **'Muaf'**
  String get ramadanFastExempt;

  /// Sayaç
  ///
  /// In tr, this message translates to:
  /// **'Kaza orucu'**
  String get ramadanFastingQada;

  /// Diyalog başlığı
  ///
  /// In tr, this message translates to:
  /// **'Ramazan hatırlatmaları'**
  String get ramadanSetupTitle;

  /// Diyalog gövdesi
  ///
  /// In tr, this message translates to:
  /// **'Sahur (imsaktan 45 dk önce) ve iftar bildirimi eklensin mi? Hatırlatıcılar listesinde görünür, dilediğinde silebilirsin.'**
  String get ramadanSetupBody;

  /// Düğme
  ///
  /// In tr, this message translates to:
  /// **'Ekle'**
  String get ramadanSetupAccept;

  /// Bildirim etiketi
  ///
  /// In tr, this message translates to:
  /// **'Sahur'**
  String get ramadanSuhoorLabel;

  /// Bildirim etiketi
  ///
  /// In tr, this message translates to:
  /// **'İftar'**
  String get ramadanIftarLabel;

  /// Bildirim mesajı
  ///
  /// In tr, this message translates to:
  /// **'Sahur ve iftar hatırlatmaları eklendi'**
  String get ramadanRemindersAdded;

  /// Ekran başlığı
  ///
  /// In tr, this message translates to:
  /// **'Konumlar'**
  String get locationsTitle;

  /// Yükleme
  ///
  /// In tr, this message translates to:
  /// **'Konumlar yükleniyor...'**
  String get locationsLoading;

  /// Hata
  ///
  /// In tr, this message translates to:
  /// **'Konumlar yüklenemedi: {error}'**
  String locationsLoadFailed(Object error);

  /// Boş durum
  ///
  /// In tr, this message translates to:
  /// **'Henüz konum eklenmedi'**
  String get locationsEmpty;

  /// Boş durum
  ///
  /// In tr, this message translates to:
  /// **'İlçeni ara ya da konumunu kullan'**
  String get locationsEmptyHint;

  /// Konum listesinin altındaki ipucu: basılı tutma menüsü (Sil).
  ///
  /// In tr, this message translates to:
  /// **'Aktif olmayan konumu silmek için satıra basılı tut.'**
  String get locationsLongPressHint;

  /// Rozet
  ///
  /// In tr, this message translates to:
  /// **'AKTİF'**
  String get locationActive;

  /// Ekran başlığı
  ///
  /// In tr, this message translates to:
  /// **'Konum ekle'**
  String get locationAddTitle;

  /// Ekran başlığı
  ///
  /// In tr, this message translates to:
  /// **'Konumu Düzenle'**
  String get locationEditTitle;

  /// Alan ipucu
  ///
  /// In tr, this message translates to:
  /// **'İl veya ilçe ara...'**
  String get locationSearchPlaceholder;

  /// Boş durum
  ///
  /// In tr, this message translates to:
  /// **'Sonuç bulunamadı.\nİl ya da ilçe adını kontrol et.'**
  String get locationSearchNoResult;

  /// Durum
  ///
  /// In tr, this message translates to:
  /// **'Konum Alınıyor...'**
  String get locationGettingPosition;

  /// Diyalog başlığı
  ///
  /// In tr, this message translates to:
  /// **'Konum İzni'**
  String get locationPermissionTitle;

  /// Diyalog gövdesi
  ///
  /// In tr, this message translates to:
  /// **'Bulunduğun ilçeyi bulup vakitleri ona göre göstermek için konum iznine ihtiyaç var. Konumun yalnız en yakın ilçeyi bulmak için kullanılır.'**
  String get locationPermissionBody;

  /// Düğme
  ///
  /// In tr, this message translates to:
  /// **'İzin Ver'**
  String get locationPermissionAllow;

  /// Hata
  ///
  /// In tr, this message translates to:
  /// **'Konum servisleri kapalı. Lütfen açın.'**
  String get locationServicesOff;

  /// Hata
  ///
  /// In tr, this message translates to:
  /// **'Konum izni kalıcı olarak reddedildi. Ayarlardan izin verin.'**
  String get locationPermissionDenied;

  /// Bildirim mesajı
  ///
  /// In tr, this message translates to:
  /// **'Konum güncellendi'**
  String get locationUpdated;

  /// Alan başlığı
  ///
  /// In tr, this message translates to:
  /// **'Özel İsim (Opsiyonel)'**
  String get locationCustomName;

  /// Alan ipucu
  ///
  /// In tr, this message translates to:
  /// **'Örn: Ev, İş, Anne Evi'**
  String get locationCustomNameHint;

  /// Düğme
  ///
  /// In tr, this message translates to:
  /// **'Değiştir'**
  String get locationChange;

  /// Hata
  ///
  /// In tr, this message translates to:
  /// **'Geri alınamadı: {error}'**
  String locationUndoFailed(Object error);

  /// Widget etiketi
  ///
  /// In tr, this message translates to:
  /// **'Yarın'**
  String get widgetTomorrow;

  /// Widget etiketi
  ///
  /// In tr, this message translates to:
  /// **'Güncel değil'**
  String get widgetStale;

  /// Widget etiketi
  ///
  /// In tr, this message translates to:
  /// **'Vakitler için uygulamayı aç'**
  String get widgetOpenApp;

  /// Widget kerahat çipi (yaklaşırken ve kerahatte): tek kelime, yanına sistem sayacı gelir.
  ///
  /// In tr, this message translates to:
  /// **'Kerahat'**
  String get widgetKerahat;

  /// Widget kerahat şeridi yaklaşırken: tek kelime, yanına başlangıca sayan sistem sayacı gelir ("Kerahate 09:41").
  ///
  /// In tr, this message translates to:
  /// **'Kerahate'**
  String get widgetKerahatSoon;

  /// Widget etiketi
  ///
  /// In tr, this message translates to:
  /// **'Uygulamayı güncelleyin'**
  String get widgetUpdateApp;

  /// Siri cevabı
  ///
  /// In tr, this message translates to:
  /// **'{prayer} {time}, {remaining} kaldı.'**
  String siriAnswer(Object prayer, Object time, Object remaining);

  /// Süre biçimi
  ///
  /// In tr, this message translates to:
  /// **'{hours} saat {minutes} dakika'**
  String durationHourMinute(Object hours, Object minutes);

  /// Süre biçimi
  ///
  /// In tr, this message translates to:
  /// **'{hours} saat'**
  String durationHour(Object hours);

  /// Süre biçimi
  ///
  /// In tr, this message translates to:
  /// **'{minutes} dakika'**
  String durationMinute(Object minutes);

  /// Hicri ay
  ///
  /// In tr, this message translates to:
  /// **'Muharrem'**
  String get hijriMuharram;

  /// Hicri ay
  ///
  /// In tr, this message translates to:
  /// **'Safer'**
  String get hijriSafar;

  /// Hicri ay
  ///
  /// In tr, this message translates to:
  /// **'Rebiülevvel'**
  String get hijriRabiAwwal;

  /// Hicri ay
  ///
  /// In tr, this message translates to:
  /// **'Rebiülahir'**
  String get hijriRabiThani;

  /// Hicri ay
  ///
  /// In tr, this message translates to:
  /// **'Cemaziyülevvel'**
  String get hijriJumadaAwwal;

  /// Hicri ay
  ///
  /// In tr, this message translates to:
  /// **'Cemaziyülahir'**
  String get hijriJumadaThani;

  /// Hicri ay
  ///
  /// In tr, this message translates to:
  /// **'Recep'**
  String get hijriRajab;

  /// Hicri ay
  ///
  /// In tr, this message translates to:
  /// **'Şaban'**
  String get hijriShaban;

  /// Hicri ay
  ///
  /// In tr, this message translates to:
  /// **'Ramazan'**
  String get hijriRamadan;

  /// Hicri ay
  ///
  /// In tr, this message translates to:
  /// **'Şevval'**
  String get hijriShawwal;

  /// Hicri ay
  ///
  /// In tr, this message translates to:
  /// **'Zilkade'**
  String get hijriDhulQadah;

  /// Hicri ay
  ///
  /// In tr, this message translates to:
  /// **'Zilhicce'**
  String get hijriDhulHijjah;

  /// Dini gün
  ///
  /// In tr, this message translates to:
  /// **'Hicri Yılbaşı'**
  String get religiousNewYear;

  /// Dini gün
  ///
  /// In tr, this message translates to:
  /// **'Aşure Günü'**
  String get religiousAshura;

  /// Dini gün
  ///
  /// In tr, this message translates to:
  /// **'Mevlid Kandili'**
  String get religiousMawlid;

  /// Dini gün
  ///
  /// In tr, this message translates to:
  /// **'Regaib Kandili'**
  String get religiousRegaib;

  /// Dini gün
  ///
  /// In tr, this message translates to:
  /// **'Miraç Kandili'**
  String get religiousMiraj;

  /// Dini gün
  ///
  /// In tr, this message translates to:
  /// **'Berat Kandili'**
  String get religiousBaraat;

  /// Dini gün
  ///
  /// In tr, this message translates to:
  /// **'Ramazan Başlangıcı'**
  String get religiousRamadanStart;

  /// Dini gün
  ///
  /// In tr, this message translates to:
  /// **'Kadir Gecesi'**
  String get religiousQadr;

  /// Dini gün
  ///
  /// In tr, this message translates to:
  /// **'Ramazan Bayramı'**
  String get religiousEidFitr;

  /// Dini gün
  ///
  /// In tr, this message translates to:
  /// **'Arefe Günü'**
  String get religiousArafah;

  /// Dini gün
  ///
  /// In tr, this message translates to:
  /// **'Kurban Bayramı'**
  String get religiousEidAdha;

  /// Bilgi notu
  ///
  /// In tr, this message translates to:
  /// **'Vakitleri elindeki takvime göre birkaç dakika kaydırabilirsin. Bildirimler, alarmlar ve widget da kaydırılmış vakti kullanır.'**
  String get calcTuneHint;

  /// Kısa dakika
  ///
  /// In tr, this message translates to:
  /// **'{minutes} dk'**
  String minutesShort(Object minutes);

  /// Durum
  ///
  /// In tr, this message translates to:
  /// **'Veriler güncel'**
  String get offlineFresh;

  /// Durum
  ///
  /// In tr, this message translates to:
  /// **'Veriler güncellenmeli'**
  String get offlineShouldUpdate;

  /// Durum
  ///
  /// In tr, this message translates to:
  /// **'Veriler çok eski, güncelleme gerekli'**
  String get offlineTooOld;

  /// Durum
  ///
  /// In tr, this message translates to:
  /// **'Veri bulunamadı'**
  String get offlineNoData;

  /// Durum
  ///
  /// In tr, this message translates to:
  /// **'İnternet bağlantısı yok. Kaydedilmiş veriler gösteriliyor.'**
  String get offlineNoConnection;

  /// Hata
  ///
  /// In tr, this message translates to:
  /// **'Veri alınamadı. Lütfen internet bağlantınızı kontrol edin.'**
  String get offlineFetchFailed;

  /// Hata
  ///
  /// In tr, this message translates to:
  /// **'Güncelleme başarısız. Kaydedilmiş veriler gösteriliyor.'**
  String get offlineUpdateFailed;

  /// Hata
  ///
  /// In tr, this message translates to:
  /// **'Veri yüklenirken hata oluştu: {error}'**
  String errorDataLoad(Object error);

  /// Hata
  ///
  /// In tr, this message translates to:
  /// **'Konum değiştirilemedi: {error}'**
  String errorLocationChange(Object error);

  /// Hata
  ///
  /// In tr, this message translates to:
  /// **'GPS yenileme hatası: {error}'**
  String errorGpsRefresh(Object error);

  /// Bildirim mesajı
  ///
  /// In tr, this message translates to:
  /// **'GPS konumu güncellendi: {location}'**
  String gpsUpdated(Object location);

  /// Hata
  ///
  /// In tr, this message translates to:
  /// **'Veri formatı değişmiş olabilir. Lütfen uygulamayı güncellemeyi deneyin.'**
  String get errorParseFormat;

  /// Yükleme
  ///
  /// In tr, this message translates to:
  /// **'Yükleniyor...'**
  String get loading;

  /// Takvim rozeti
  ///
  /// In tr, this message translates to:
  /// **'BUGÜN'**
  String get today;

  /// Sayaç etiketi
  ///
  /// In tr, this message translates to:
  /// **'SONRAKİ'**
  String get nextLabel;

  /// Hata
  ///
  /// In tr, this message translates to:
  /// **'QR görevi için bir kod okut ya da yaz'**
  String get alarmQrRequired;

  /// Düğme
  ///
  /// In tr, this message translates to:
  /// **'Kayıtlı kodlardan seç'**
  String get alarmPickSavedCode;

  /// Ayar
  ///
  /// In tr, this message translates to:
  /// **'Hangi vakte göre?'**
  String get alarmAnchorQuestion;

  /// Yön
  ///
  /// In tr, this message translates to:
  /// **'Önce'**
  String get alarmBefore;

  /// Yön
  ///
  /// In tr, this message translates to:
  /// **'Sonra'**
  String get alarmAfter;

  /// Yön
  ///
  /// In tr, this message translates to:
  /// **'Vakitten önce'**
  String get alarmBeforePrayer;

  /// Yön
  ///
  /// In tr, this message translates to:
  /// **'Vakitten sonra'**
  String get alarmAfterPrayer;

  /// Hata
  ///
  /// In tr, this message translates to:
  /// **'Ses dosyası alınamadı'**
  String get alarmSoundImportFailed;

  /// Ayar
  ///
  /// In tr, this message translates to:
  /// **'Erteleme süresi'**
  String get alarmSnoozeMinutes;

  /// Diyalog
  ///
  /// In tr, this message translates to:
  /// **'Kodu kütüphaneye kaydet'**
  String get qrSaveTitle;

  /// Alan ipucu
  ///
  /// In tr, this message translates to:
  /// **'Örn. Banyo aynası'**
  String get qrSaveHint;

  /// Boş durum
  ///
  /// In tr, this message translates to:
  /// **'Henüz kayıtlı kod yok — okuttuğun kodu kaydederek başla'**
  String get qrLibraryEmpty;

  /// Diyalog
  ///
  /// In tr, this message translates to:
  /// **'Kodu yeniden adlandır'**
  String get qrRenameTitle;

  /// Diyalog
  ///
  /// In tr, this message translates to:
  /// **'Kod kullanımda'**
  String get qrInUseTitle;

  /// Diyalog gövdesi
  ///
  /// In tr, this message translates to:
  /// **'Bu kodu şu alarmlar görev olarak kullanıyor: {alarms}. Kütüphaneden silmek alarmı bozmaz ama kodu yeniden seçemezsin.'**
  String qrInUseBody(Object alarms);

  /// Düğme
  ///
  /// In tr, this message translates to:
  /// **'Yine de sil'**
  String get qrDeleteAnyway;

  /// Varsayılan ad
  ///
  /// In tr, this message translates to:
  /// **'QR kod'**
  String get qrDefaultName;

  /// Alan ipucu
  ///
  /// In tr, this message translates to:
  /// **'Kodu okut ya da yaz'**
  String get qrFieldHint;

  /// İpucu
  ///
  /// In tr, this message translates to:
  /// **'Kodu okut'**
  String get qrScanTooltip;

  /// Bilgi notu
  ///
  /// In tr, this message translates to:
  /// **'Kodu yatağından uzak bir yere yapıştır: banyo kapısı, mutfak. Alarm ancak bu kod okutulunca kapanır.'**
  String get qrFieldNote;

  /// Zaman
  ///
  /// In tr, this message translates to:
  /// **'az önce'**
  String get stopJustNow;

  /// Zaman
  ///
  /// In tr, this message translates to:
  /// **'{minutes} dk önce'**
  String stopMinutesAgo(Object minutes);

  /// Kalan hak
  ///
  /// In tr, this message translates to:
  /// **'{count} hak kaldı'**
  String stopSnoozeLeft(Object count);

  /// Düğme
  ///
  /// In tr, this message translates to:
  /// **'Görevi yap'**
  String get stopDoMission;

  /// Bilgi
  ///
  /// In tr, this message translates to:
  /// **'Seçim yapmazsan alarm {countdown} sonra döner'**
  String stopReturnsIn(Object countdown);

  /// Bilgi
  ///
  /// In tr, this message translates to:
  /// **'Dokunmazsan {countdown} sonra kapanır'**
  String stopClosesIn(Object countdown);

  /// Bilgi
  ///
  /// In tr, this message translates to:
  /// **'Süre doldu, alarm geri dönüyor'**
  String get missionTimeUp;

  /// Bilgi
  ///
  /// In tr, this message translates to:
  /// **'süre bitince alarm geri döner'**
  String get missionCountdownNote;

  /// Düğme
  ///
  /// In tr, this message translates to:
  /// **'Alarmı tamamen kapat'**
  String get missionCloseCompletely;

  /// Hata
  ///
  /// In tr, this message translates to:
  /// **'Yanlış, tekrar dene.'**
  String get missionWrongAnswer;

  /// Durum
  ///
  /// In tr, this message translates to:
  /// **'tamamlandı'**
  String get missionShakeDone;

  /// Hata
  ///
  /// In tr, this message translates to:
  /// **'Bu alarma kayıtlı bir QR kod yok.'**
  String get qrMissionNoCode;

  /// Bilgi
  ///
  /// In tr, this message translates to:
  /// **'Alarmı düzenleyip kod ekleyebilir ya da acil çıkışı kullanabilirsin.'**
  String get qrMissionNoCodeHint;

  /// Hata
  ///
  /// In tr, this message translates to:
  /// **'Farklı bir kod okundu'**
  String get qrMissionMismatch;

  /// Yönerge
  ///
  /// In tr, this message translates to:
  /// **'Kaydettiğin kodu okut'**
  String get qrMissionScanSaved;

  /// Yönerge
  ///
  /// In tr, this message translates to:
  /// **'Alarmı kurarken kaydettiğin kodu bul ve onu okut.'**
  String get qrMissionFindCode;

  /// Yönerge
  ///
  /// In tr, this message translates to:
  /// **'Kamerayı koda doğru tut.'**
  String get qrMissionAimCamera;

  /// Acil çıkış cümlesi
  ///
  /// In tr, this message translates to:
  /// **'alarmı kapatıyorum'**
  String get abortDismissing;

  /// Acil çıkış cümlesi
  ///
  /// In tr, this message translates to:
  /// **'görevi yapmadan alarmı kapatıyorum'**
  String get abortDismissingHard;

  /// Diyalog
  ///
  /// In tr, this message translates to:
  /// **'Alarmı görevi yapmadan kapatıyorsun.'**
  String get abortTitle;

  /// Bilgi
  ///
  /// In tr, this message translates to:
  /// **'Çıkış artık en zor kademede; daha da zorlaşmayacak.'**
  String get abortMaxLevel;

  /// Bilgi
  ///
  /// In tr, this message translates to:
  /// **'Bir dahaki sefere çıkış daha zor olacak.'**
  String get abortHarderNext;

  /// Yönerge
  ///
  /// In tr, this message translates to:
  /// **'Şunu birebir yaz: “{phrase}”'**
  String abortTypePhrase(Object phrase);

  /// Alan ipucu
  ///
  /// In tr, this message translates to:
  /// **'Cümleyi yaz'**
  String get abortPhraseHint;

  /// Yönerge
  ///
  /// In tr, this message translates to:
  /// **'Kapatmak için 3 saniye basılı tut'**
  String get abortHoldToClose;

  /// Düğme
  ///
  /// In tr, this message translates to:
  /// **'Bildirim Ekle'**
  String get remindersAddButton;

  /// Bölüm
  ///
  /// In tr, this message translates to:
  /// **'Bildirim Zamanı'**
  String get remindersTimeSection;

  /// Bildirim düzenleme sayfası başlığı (ekleme)
  ///
  /// In tr, this message translates to:
  /// **'Yeni bildirim'**
  String get remindersNew;

  /// Bildirim düzenleme sayfası başlığı (güncelleme)
  ///
  /// In tr, this message translates to:
  /// **'Bildirimi düzenle'**
  String get remindersEdit;

  /// Bildirim hedefi seçici satırı
  ///
  /// In tr, this message translates to:
  /// **'Ne zaman?'**
  String get remindersWhen;

  /// No description provided for @remindersPrayerGroup.
  ///
  /// In tr, this message translates to:
  /// **'Namaz vakitleri'**
  String get remindersPrayerGroup;

  /// No description provided for @remindersDerivedGroup.
  ///
  /// In tr, this message translates to:
  /// **'Hesaplanan vakitler'**
  String get remindersDerivedGroup;

  /// Hesaplanan vakit seçilince açıklama kartındaki genel not
  ///
  /// In tr, this message translates to:
  /// **'Bu saatler ezan vakti değildir; güneş, öğle ve akşam vakitlerinden hesaplanır.'**
  String get remindersDerivedExplain;

  /// No description provided for @remindersFormulaIshraq.
  ///
  /// In tr, this message translates to:
  /// **'Güneş vaktinden 45 dk sonra'**
  String get remindersFormulaIshraq;

  /// No description provided for @remindersFormulaIstiwa.
  ///
  /// In tr, this message translates to:
  /// **'Öğle vaktinden 10 dk önce'**
  String get remindersFormulaIstiwa;

  /// No description provided for @remindersFormulaPreMaghrib.
  ///
  /// In tr, this message translates to:
  /// **'Akşam vaktinden 45 dk önce'**
  String get remindersFormulaPreMaghrib;

  /// No description provided for @remindersFormulaMidnight.
  ///
  /// In tr, this message translates to:
  /// **'Akşam ile ertesi imsak arasının ortası'**
  String get remindersFormulaMidnight;

  /// No description provided for @remindersFormulaLastThird.
  ///
  /// In tr, this message translates to:
  /// **'Akşam ile ertesi imsak arasındaki gecenin son üçte birinin başı'**
  String get remindersFormulaLastThird;

  /// Seçilen noktanın bugünkü saati
  ///
  /// In tr, this message translates to:
  /// **'Bugün {time}'**
  String remindersTodayAt(String time);

  /// Bildirimin bir sonraki çalma anı önizlemesi
  ///
  /// In tr, this message translates to:
  /// **'Sıradaki: {day} {time}'**
  String remindersNextPreview(String day, String time);

  /// Bölüm
  ///
  /// In tr, this message translates to:
  /// **'Günler'**
  String get remindersDaysSection;

  /// Bölüm
  ///
  /// In tr, this message translates to:
  /// **'Etiket (isteğe bağlı)'**
  String get remindersLabelSection;

  /// Seçenek
  ///
  /// In tr, this message translates to:
  /// **'Tam vaktinde'**
  String get remindersOnTimeOption;

  /// Seçenek
  ///
  /// In tr, this message translates to:
  /// **'Öncesinde'**
  String get remindersBeforeOption;

  /// Yönerge
  ///
  /// In tr, this message translates to:
  /// **'Dakika seçin'**
  String get remindersPickMinutes;

  /// Hata
  ///
  /// In tr, this message translates to:
  /// **'En az 1 dk önce olabilir'**
  String get remindersMinOffsetError;

  /// Hata
  ///
  /// In tr, this message translates to:
  /// **'Bu vakitten en fazla {max} önce bildirim ekleyebilirsin.'**
  String remindersMaxOffsetError(String max);

  /// Bildirim listesinin altındaki ipucu: basılı tutma menüsü (Sil).
  ///
  /// In tr, this message translates to:
  /// **'Silmek için satıra basılı tut.'**
  String get remindersLongPressHint;

  /// Bilgi
  ///
  /// In tr, this message translates to:
  /// **'Her vakit için tam vaktinde veya X dakika önce hatırlatma alabilirsiniz.'**
  String get remindersIntro;

  /// Alarm listesinin altındaki ipucu: basılı tutma menüsü (Kopyala / Sil).
  ///
  /// In tr, this message translates to:
  /// **'Kopyalamak ya da silmek için satıra basılı tut. Silinen alarmı \"Geri al\" ile geri getirebilirsin.'**
  String get alarmsLongPressHint;

  /// Bilgi
  ///
  /// In tr, this message translates to:
  /// **'Alarmlar vakit verisi güncellendikçe yeniden planlanır.'**
  String get alarmsRescheduleNote;

  /// Uyarı
  ///
  /// In tr, this message translates to:
  /// **'Sesli alarm için iOS 26.1 ve üzeri gerekir. Cihazını güncellediğinde alarmların burada olacak.'**
  String get alarmsUnsupported;

  /// Destek olmayan cihazda saklanan alarm sayisi.
  ///
  /// In tr, this message translates to:
  /// **'{count, plural, =1{1 kayıtlı alarm korunuyor.} other{{count} kayıtlı alarm korunuyor.}}'**
  String alarmsUnsupportedKept(int count);

  /// Uyarı
  ///
  /// In tr, this message translates to:
  /// **'Alarmların çalması için izin gerekiyor.'**
  String get alarmsNeedPermission;

  /// Düğme
  ///
  /// In tr, this message translates to:
  /// **'İzin ver'**
  String get permissionGrant;

  /// Uyarı
  ///
  /// In tr, this message translates to:
  /// **'Bildirim almak için izin vermeniz gerekiyor.'**
  String get notificationsNeedPermission;

  /// Uyarı
  ///
  /// In tr, this message translates to:
  /// **'Tam zamanlı alarm kapalı. Bildirimler gecikebilir.'**
  String get exactAlarmOff;

  /// Düğme
  ///
  /// In tr, this message translates to:
  /// **'Aç'**
  String get actionOpen;

  /// Bildirim mesajı
  ///
  /// In tr, this message translates to:
  /// **'{label} alarmı silindi'**
  String alarmDeleted(Object label);

  /// Bildirim mesajı
  ///
  /// In tr, this message translates to:
  /// **'Alarm kapatıldı'**
  String get alarmTurnedOff;

  /// Erteleme bilgisi
  ///
  /// In tr, this message translates to:
  /// **'{time}\'te çalacak'**
  String snoozeUntil(Object time);

  /// Tema
  ///
  /// In tr, this message translates to:
  /// **'Koyu'**
  String get themeDark;

  /// Tema
  ///
  /// In tr, this message translates to:
  /// **'Açık'**
  String get themeLight;

  /// Tema
  ///
  /// In tr, this message translates to:
  /// **'Sistem'**
  String get themeSystem;

  /// Bölüm
  ///
  /// In tr, this message translates to:
  /// **'Tema'**
  String get themeLabel;

  /// Ayar
  ///
  /// In tr, this message translates to:
  /// **'Vakte göre renk'**
  String get appearanceTimeColor;

  /// Ayar açıklaması
  ///
  /// In tr, this message translates to:
  /// **'Zemin gün içinde ilerler'**
  String get appearanceTimeColorOn;

  /// Ayar açıklaması
  ///
  /// In tr, this message translates to:
  /// **'Sabit bir palet seçin'**
  String get appearanceTimeColorOff;

  /// Alt bilgi
  ///
  /// In tr, this message translates to:
  /// **'Sürüm yükleniyor...'**
  String get settingsVersionLoading;

  /// Alt bilgi
  ///
  /// In tr, this message translates to:
  /// **'Sürüm {version}'**
  String settingsVersion(Object version);

  /// Alt bilgi
  ///
  /// In tr, this message translates to:
  /// **'Vakitler cihazında saklanır; sunucuya yalnız ilçe araması ve konum çözümleme gider.'**
  String get settingsFooter;

  /// Gizlilik metni
  ///
  /// In tr, this message translates to:
  /// **'Konumun ve kayıtlı ilçelerin cihazında saklanır. Arama metni ve konum çözümleme için yaklaşık koordinat (~100 m) yalnızca bize ait vakit sunucusuna gönderilir; sunucu bunları saklamaz ve kimliğinle ilişkilendirmez. Vakit verisi Diyanet İşleri Başkanlığı\'ndan alınır. Yakındaki camiler aramasında koordinat yalnız açtığın harita uygulamasına iletilir.'**
  String get privacyBody;

  /// Gizlilik penceresinde yayındaki tam politikayı açan düğme
  ///
  /// In tr, this message translates to:
  /// **'Tam metni aç'**
  String get privacyFullPolicy;

  /// Saat dilimi
  ///
  /// In tr, this message translates to:
  /// **'Yaz saati uygulanıyor ({offset})'**
  String dstSummer(Object offset);

  /// Saat dilimi
  ///
  /// In tr, this message translates to:
  /// **'Kış saati uygulanıyor ({offset})'**
  String dstWinter(Object offset);

  /// Gün kısaltması
  ///
  /// In tr, this message translates to:
  /// **'Pzt'**
  String get weekdayShortMon;

  /// Gün kısaltması
  ///
  /// In tr, this message translates to:
  /// **'Sal'**
  String get weekdayShortTue;

  /// Gün kısaltması
  ///
  /// In tr, this message translates to:
  /// **'Çar'**
  String get weekdayShortWed;

  /// Gün kısaltması
  ///
  /// In tr, this message translates to:
  /// **'Per'**
  String get weekdayShortThu;

  /// Gün kısaltması
  ///
  /// In tr, this message translates to:
  /// **'Cum'**
  String get weekdayShortFri;

  /// Gün kısaltması
  ///
  /// In tr, this message translates to:
  /// **'Cmt'**
  String get weekdayShortSat;

  /// Gün kısaltması
  ///
  /// In tr, this message translates to:
  /// **'Paz'**
  String get weekdayShortSun;

  /// Gün harfi
  ///
  /// In tr, this message translates to:
  /// **'Pt'**
  String get weekdayLetterMon;

  /// Gün harfi
  ///
  /// In tr, this message translates to:
  /// **'Sa'**
  String get weekdayLetterTue;

  /// Gün harfi
  ///
  /// In tr, this message translates to:
  /// **'Ça'**
  String get weekdayLetterWed;

  /// Gün harfi
  ///
  /// In tr, this message translates to:
  /// **'Pe'**
  String get weekdayLetterThu;

  /// Gün harfi
  ///
  /// In tr, this message translates to:
  /// **'Cu'**
  String get weekdayLetterFri;

  /// Gün harfi
  ///
  /// In tr, this message translates to:
  /// **'Ct'**
  String get weekdayLetterSat;

  /// Gün harfi
  ///
  /// In tr, this message translates to:
  /// **'Pa'**
  String get weekdayLetterSun;

  /// Sapma etiketi
  ///
  /// In tr, this message translates to:
  /// **'{sign}{minutes} dk'**
  String offsetMinutes(Object sign, Object minutes);

  /// Ertelenmiş alarm satırının alt metni; 'Ertelendi' rozette.
  ///
  /// In tr, this message translates to:
  /// **'{time}\'te çalacak'**
  String snoozeRingsAt(Object time);

  /// Alarm satırı ve Sıradaki kartındaki geri sayım rozetinin başlığı.
  ///
  /// In tr, this message translates to:
  /// **'ERTELENDİ'**
  String get snoozeBadgeLabel;

  /// Rozetin erişilebilirlik etiketi.
  ///
  /// In tr, this message translates to:
  /// **'Ertelendi, {time}\'te çalacak, seçenekler için dokun'**
  String snoozeBadgeSemantics(Object time);

  /// Hata
  ///
  /// In tr, this message translates to:
  /// **'Hata: {error}'**
  String errorGenericWith(Object error);

  /// Bildirim mesajı
  ///
  /// In tr, this message translates to:
  /// **'{location} silindi'**
  String locationDeleted(Object location);

  /// Konum düzenleme ekranında Kaydet'in altındaki silme düğmesi; aktif konumda görünmez.
  ///
  /// In tr, this message translates to:
  /// **'Konumu sil'**
  String get locationDeleteAction;

  /// Android bildirim kanalinin sistem ayarlarindaki adi.
  ///
  /// In tr, this message translates to:
  /// **'Ezan Vakti Bildirimleri'**
  String get androidChannelName;

  /// Android bildirim kanalinin sistem ayarlarindaki aciklamasi.
  ///
  /// In tr, this message translates to:
  /// **'Namaz vakitlerini bildiren bildirimler'**
  String get androidChannelDescription;

  /// Gorev ekranindaki erteleme dugmesi; sure ve kalan hak.
  ///
  /// In tr, this message translates to:
  /// **'{minutes} dk ertele · {count} hak'**
  String missionSnoozeAction(int minutes, int count);

  /// Uygulama adi; Android gorev listesi ve ayarlar basligi.
  ///
  /// In tr, this message translates to:
  /// **'Ezan Vakti & Alarm'**
  String get appName;

  /// Alarmin bagli oldugu namaz vaktini secen satirin etiketi.
  ///
  /// In tr, this message translates to:
  /// **'Vakit'**
  String get alarmAnchorLabel;

  /// Kaydirma araligi ipucu.
  ///
  /// In tr, this message translates to:
  /// **'1 - {max} dk'**
  String offsetRangeHint(int max);

  /// Ara ekrandaki erteleme dugmesi.
  ///
  /// In tr, this message translates to:
  /// **'Ertele · {minutes} dk'**
  String stopSnoozeAction(int minutes);

  /// Bir adim geri donen dugme.
  ///
  /// In tr, this message translates to:
  /// **'Geri'**
  String get actionBack;

  /// GPS secenegi alt metni.
  ///
  /// In tr, this message translates to:
  /// **'Otomatik konum tespiti'**
  String get locationAutoDetect;

  /// Kayitli konum sayisi basligi.
  ///
  /// In tr, this message translates to:
  /// **'{count} konum'**
  String locationsCount(int count);

  /// Bir dakikadan az kalan geri sayim.
  ///
  /// In tr, this message translates to:
  /// **'<1dk'**
  String get countdownLessThanMinute;

  /// Kisa geri sayim; yalnizca dakika.
  ///
  /// In tr, this message translates to:
  /// **'{minutes}dk'**
  String countdownMinutesShort(int minutes);

  /// Kisa geri sayim; saat ve dakika.
  ///
  /// In tr, this message translates to:
  /// **'{hours}s {minutes}dk'**
  String countdownHourMinuteShort(int hours, int minutes);

  /// Sallama gorevinde kalan sallama sayisinin alt metni.
  ///
  /// In tr, this message translates to:
  /// **'kez daha salla'**
  String get missionShakeRemaining;

  /// Sabit saatli alarm bolumunun basligi.
  ///
  /// In tr, this message translates to:
  /// **'Saat'**
  String get alarmFixedSection;

  /// Cipali alarmin zamanlama bolumu basligi.
  ///
  /// In tr, this message translates to:
  /// **'Zamanlama'**
  String get alarmTimingSection;

  /// Kaydirma yok; tam vakitte calan secenek.
  ///
  /// In tr, this message translates to:
  /// **'Tam vaktinde'**
  String get alarmExactTime;

  /// Erteleme suresi secenegi.
  ///
  /// In tr, this message translates to:
  /// **'{minutes} dakika'**
  String alarmSnoozeMinutesOption(int minutes);

  /// Etiketi olmayan alarmin gorunen adi.
  ///
  /// In tr, this message translates to:
  /// **'Alarm'**
  String get alarmDefaultLabel;

  /// Dosya seciciye verilen ses dosyasi turu adi.
  ///
  /// In tr, this message translates to:
  /// **'Ses'**
  String get soundFileTypeLabel;

  /// Ara ekranin ust basligi.
  ///
  /// In tr, this message translates to:
  /// **'ALARM DURDURULDU'**
  String get stopHeadline;

  /// Ara ekranin ertelenmis kipindeki ust basligi.
  ///
  /// In tr, this message translates to:
  /// **'ALARM ERTELENDİ'**
  String get stopSnoozedHeadline;

  /// Ertelenmis kipte kahraman sayacin altindaki calma saati.
  ///
  /// In tr, this message translates to:
  /// **'{time}\'te çalar'**
  String stopRingsAt(String time);

  /// Ertelenmis kipte kucuk satirdaki erteleme sayisi.
  ///
  /// In tr, this message translates to:
  /// **'{count} kez ertelendi'**
  String stopSnoozedCount(Object count);

  /// Gorevsiz alarmin ertelenmis kipindeki birincil dugme: erteleme iptal, alarm bugunluk biter.
  ///
  /// In tr, this message translates to:
  /// **'Alarmı kapat'**
  String get stopCloseAlarm;

  /// Ara ekranda siradaki vakit satiri: ad, saat, kalan sure.
  ///
  /// In tr, this message translates to:
  /// **'Sıradaki {prayer} · {time} · {remaining}'**
  String stopNextPrayer(String prayer, String time, String remaining);

  /// Ara ekranda gorev ozeti.
  ///
  /// In tr, this message translates to:
  /// **'{mission} · {level} · {seconds} sn'**
  String stopMissionSummary(String mission, String level, int seconds);

  /// Matematik goreviniin cevap alani ipucu.
  ///
  /// In tr, this message translates to:
  /// **'Cevap'**
  String get missionAnswerHint;

  /// Son soruda gorunen dugme.
  ///
  /// In tr, this message translates to:
  /// **'Bitir'**
  String get missionFinish;

  /// Ara sorularda gorunen dugme.
  ///
  /// In tr, this message translates to:
  /// **'Onayla'**
  String get missionConfirm;

  /// Acil cikis penceresindeki geri sayim.
  ///
  /// In tr, this message translates to:
  /// **'Bekle: {seconds} sn'**
  String missionAbortWait(int seconds);

  /// Tam ekran QR tarayicinin basligi.
  ///
  /// In tr, this message translates to:
  /// **'Kodu okut'**
  String get qrScannerTitle;

  /// QR okuyucudaki flas dugmesi, kapaliyken.
  ///
  /// In tr, this message translates to:
  /// **'Flaşı aç'**
  String get qrTorchOn;

  /// QR okuyucudaki flas dugmesi, acikken.
  ///
  /// In tr, this message translates to:
  /// **'Flaşı kapat'**
  String get qrTorchOff;

  /// QR kod alaninin bolum etiketi.
  ///
  /// In tr, this message translates to:
  /// **'QR KOD'**
  String get qrSectionLabel;

  /// GPS ile eklenen konumun tur etiketi.
  ///
  /// In tr, this message translates to:
  /// **'GPS Konumu'**
  String get locationTypeGps;

  /// Elle eklenen konumun tur etiketi.
  ///
  /// In tr, this message translates to:
  /// **'Manuel'**
  String get locationTypeManual;

  /// Konum kaydedilemedigindeki uyari.
  ///
  /// In tr, this message translates to:
  /// **'Kaydedilemedi: {error}'**
  String locationSaveFailed(String error);

  /// Surum numarasi okunamadiginda gosterilir.
  ///
  /// In tr, this message translates to:
  /// **'Bilinmiyor'**
  String get versionUnknown;

  /// GPS izni yokken gosterilen hata.
  ///
  /// In tr, this message translates to:
  /// **'Konum izni gerekli'**
  String get errorLocationPermission;

  /// Hatırlatıcı listesi gösterimi ve sıralaması
  ///
  /// In tr, this message translates to:
  /// **'{minutes} dk sonra'**
  String reminderMinutesAfter(int minutes);

  /// Hatırlatıcı listesi gösterimi ve sıralaması
  ///
  /// In tr, this message translates to:
  /// **'Çalma saati için vakit verisi gerekiyor'**
  String get reminderTimeUnavailable;

  /// Hatırlatıcı listesi gösterimi ve sıralaması
  ///
  /// In tr, this message translates to:
  /// **'Sırala'**
  String get reminderSort;

  /// Hatırlatıcı listesi gösterimi ve sıralaması
  ///
  /// In tr, this message translates to:
  /// **'Özel sıralama'**
  String get reminderSortCustom;

  /// Hatırlatıcı listesi gösterimi ve sıralaması
  ///
  /// In tr, this message translates to:
  /// **'Çalma zamanına göre'**
  String get reminderSortNextFire;

  /// Hatırlatıcı listesi gösterimi ve sıralaması
  ///
  /// In tr, this message translates to:
  /// **'Ada göre'**
  String get reminderSortName;

  /// Hatırlatıcı listesi gösterimi ve sıralaması
  ///
  /// In tr, this message translates to:
  /// **'Sırayı düzenle'**
  String get reminderReorder;

  /// Hatırlatıcı listesi gösterimi ve sıralaması
  ///
  /// In tr, this message translates to:
  /// **'Sıralamayı bitir'**
  String get reminderReorderDone;

  /// Hatırlatıcı listesi gösterimi ve sıralaması
  ///
  /// In tr, this message translates to:
  /// **'Sırayı değiştirmek için tutamacı sürükle.'**
  String get reminderReorderHint;

  /// Hatırlatıcı listesi gösterimi ve sıralaması
  ///
  /// In tr, this message translates to:
  /// **'Sıralama kaydedilemedi. Yeniden dene.'**
  String get reminderOrderSaveFailed;

  /// Hatırlatıcı listesi gösterimi ve sıralaması
  ///
  /// In tr, this message translates to:
  /// **'Kayıtlı sıralama yüklenemedi. Ekranı yeniden aç.'**
  String get reminderOrderLoadFailed;

  /// Kısa süre gösterimindeki saat birimi.
  ///
  /// In tr, this message translates to:
  /// **'{hours} sa'**
  String durationHoursShort(int hours);

  /// Kısa süre gösterimindeki gün birimi.
  ///
  /// In tr, this message translates to:
  /// **'{days} gün'**
  String durationDaysShort(int days);

  /// Bir vakitten ne kadar önce çalışılacağını belirtir.
  ///
  /// In tr, this message translates to:
  /// **'{duration} önce'**
  String reminderBeforeDuration(String duration);

  /// Bir vakitten ne kadar sonra çalışılacağını belirtir.
  ///
  /// In tr, this message translates to:
  /// **'{duration} sonra'**
  String reminderAfterDuration(String duration);

  /// Sessiz pencerenin vakitten önceki ve sonraki süreleri.
  ///
  /// In tr, this message translates to:
  /// **'{before} önce – {after} sonra'**
  String quietWindowDurationSummary(String before, String after);

  /// Sessiz aralık düzenleme panelinin en altındaki silme düğmesi.
  ///
  /// In tr, this message translates to:
  /// **'Sessiz vakti sil'**
  String get quietWindowDeleteAction;

  /// Sessiz aralık silinince çıkan çubuk; yanında "Geri al" durur.
  ///
  /// In tr, this message translates to:
  /// **'Sessiz vakit silindi'**
  String get quietWindowDeleted;

  /// Bir olaydan bu yana geçen süre.
  ///
  /// In tr, this message translates to:
  /// **'{duration} önce'**
  String durationAgo(String duration);

  /// Bildirim gövdesinde hedef vakte kalan yerelleştirilmiş süre.
  ///
  /// In tr, this message translates to:
  /// **'{name} vaktine {duration} kaldı'**
  String notificationDurationLeft(String name, String duration);

  /// Ana ekran kerahat bandı: tek kelime, yanında başlangıca ya da bitişe sayan sayaç.
  ///
  /// In tr, this message translates to:
  /// **'Kerahat'**
  String get kerahatBandLabel;

  /// Ana ekran kerahat bandı yaklaşırken: tek kelime, yanında başlangıca sayan sayaç ("Kerahate 13:41").
  ///
  /// In tr, this message translates to:
  /// **'Kerahate'**
  String get kerahatSoonBandLabel;

  /// Güneş doğduktan sonraki kerahat aralığı.
  ///
  /// In tr, this message translates to:
  /// **'Güneş sonrası'**
  String get kerahatAfterSunrise;

  /// Öğle öncesindeki istiva kerahat aralığı.
  ///
  /// In tr, this message translates to:
  /// **'Öğle öncesi'**
  String get kerahatBeforeDhuhr;

  /// Güneş batmadan önceki kerahat aralığı.
  ///
  /// In tr, this message translates to:
  /// **'Akşam öncesi'**
  String get kerahatBeforeMaghrib;

  /// Kerahat aralığının başlangıç ve bitiş saati.
  ///
  /// In tr, this message translates to:
  /// **'{start}–{end}'**
  String kerahatTimeRange(String start, String end);

  /// Kerahat bilgi panelinin başlığı.
  ///
  /// In tr, this message translates to:
  /// **'Kerahat vakitleri'**
  String get kerahatSheetTitle;

  /// Kerahat hesabının yaklaşık olduğunu açıklayan bilgi.
  ///
  /// In tr, this message translates to:
  /// **'Bu aralıklar mutedil bölgeler için yaklaşık 45/10/45 dakika olarak hesaplanır.'**
  String get kerahatApproximation;

  /// Kerahat hükümlerindeki temel fark ve İkindi istisnası.
  ///
  /// In tr, this message translates to:
  /// **'Hükümler namaz türüne ve mezhebe göre değişebilir. Güneş batarken o günün İkindi farzı kılınabilir.'**
  String get kerahatExceptions;

  /// Kerahat açıklamasının kaynak adı.
  ///
  /// In tr, this message translates to:
  /// **'Kaynak: Diyanet Din İşleri Yüksek Kurulu'**
  String get kerahatSourceName;

  /// No description provided for @alarmChangeFailed.
  ///
  /// In tr, this message translates to:
  /// **'Alarm değişikliği tamamlanamadı. Yeniden dene.'**
  String get alarmChangeFailed;

  /// No description provided for @alarmCancellationPending.
  ///
  /// In tr, this message translates to:
  /// **'Cihazdaki alarm kaydı kaldırılamadı'**
  String get alarmCancellationPending;

  /// Ayarlar satırı: vakit başına ± dakika düzeltmesi ekranı
  ///
  /// In tr, this message translates to:
  /// **'Vakit düzeltme'**
  String get settingsPrayerTune;

  /// Ayarlar > Bilgi > Veri kaynağı değeri
  ///
  /// In tr, this message translates to:
  /// **'Diyanet İşleri Başkanlığı'**
  String get dataSourceDiyanet;

  /// Arama sonucunda eşanlam: seçilen ilçe bu adı kapsar
  ///
  /// In tr, this message translates to:
  /// **'{alias} buna dahil'**
  String placeAliasIncluded(String alias);

  /// Arama/GPS çözümleme sunucuya ulaşamadı
  ///
  /// In tr, this message translates to:
  /// **'Konum eklemek için internet gerekli.'**
  String get locationNeedsInternet;

  /// GPS koordinatı sunucunun kapsamı (Türkiye) dışında
  ///
  /// In tr, this message translates to:
  /// **'Bu bölge henüz desteklenmiyor; ilçeni ara ve seç.'**
  String get locationNoCoverage;

  /// GPS çözümleme sonrası onay bandı
  ///
  /// In tr, this message translates to:
  /// **'Vakitler {place} için gösterilecek'**
  String locationGpsConfirm(String place);

  /// Onay düğmesi
  ///
  /// In tr, this message translates to:
  /// **'Onayla'**
  String get actionConfirm;

  /// Konum düzenleme: ilçe arama panelini açar
  ///
  /// In tr, this message translates to:
  /// **'İlçeyi değiştir'**
  String get locationEditChangeDistrict;

  /// Tek seferlik konum doğrulama ekranı başlığı
  ///
  /// In tr, this message translates to:
  /// **'Konumlarını doğrula'**
  String get migrationTitle;

  /// Doğrulama ekranı açıklaması
  ///
  /// In tr, this message translates to:
  /// **'Vakitler artık Diyanet\'in ilçe tablosundan geliyor. Aşağıdaki kayıtlı konumlar için doğru ilçeyi seç.'**
  String get migrationIntro;

  /// Belirsiz eşleşme kartı alt satırı
  ///
  /// In tr, this message translates to:
  /// **'Birden fazla eşleşme var; doğru ilçeyi seç.'**
  String get migrationAmbiguousHint;

  /// Sunucuda karşılığı olmayan (Türkiye dışı) konum
  ///
  /// In tr, this message translates to:
  /// **'Bu konum artık desteklenmiyor.'**
  String get migrationUnsupported;

  /// Doğrulama kartında arama panelini açan düğme
  ///
  /// In tr, this message translates to:
  /// **'Başka ilçe ara'**
  String get migrationSearchOther;

  /// Aktif konum kartında Sil yerine gösterilen ipucu
  ///
  /// In tr, this message translates to:
  /// **'Aktif konum silinemez; bir ilçe seç.'**
  String get migrationActiveCannotDelete;

  /// Ana ekran: eşlenmemiş aktif konum, çevrimdışı
  ///
  /// In tr, this message translates to:
  /// **'Bu konum için ilçe doğrulaması gerekiyor. İnternete bağlanıp yeniden dene.'**
  String get locationNeedsVerification;

  /// Seçim düğmesi
  ///
  /// In tr, this message translates to:
  /// **'Seç'**
  String get actionSelect;

  /// Ayarlar > Bilgi altındaki atıf satırı
  ///
  /// In tr, this message translates to:
  /// **'İlçe koordinatları © OpenStreetMap katkıcıları'**
  String get osmDistrictAttribution;

  /// Ana sayfa kartı başlığı
  ///
  /// In tr, this message translates to:
  /// **'Günün Ayeti'**
  String get dailyVerseTitle;

  /// Ana sayfa kartı başlığı
  ///
  /// In tr, this message translates to:
  /// **'Günün Hadisi'**
  String get dailyHadithTitle;

  /// Ana sayfa kartı başlığı
  ///
  /// In tr, this message translates to:
  /// **'Günün Duası'**
  String get dailyPrayerTitle;

  /// Karta basılı tutunca metin panoya kopyalandı
  ///
  /// In tr, this message translates to:
  /// **'Kopyalandı'**
  String get dailyContentCopied;

  /// Araç adı
  ///
  /// In tr, this message translates to:
  /// **'Yakındaki camiler'**
  String get toolsMosques;

  /// Araç açıklaması
  ///
  /// In tr, this message translates to:
  /// **'Harita uygulamanda ara'**
  String get toolsMosquesHint;

  /// Harita uygulamasına gönderilen arama metni
  ///
  /// In tr, this message translates to:
  /// **'cami'**
  String get mosqueSearchQuery;

  /// Cami araması konum seçeneği
  ///
  /// In tr, this message translates to:
  /// **'Vakit konumuna göre ({place})'**
  String mosquesByPrayerLocation(String place);

  /// Cami araması konum seçeneği
  ///
  /// In tr, this message translates to:
  /// **'Bulunduğum yere göre'**
  String get mosquesByCurrentLocation;

  /// Telefon konumu alınamadığında soru
  ///
  /// In tr, this message translates to:
  /// **'Konumun alınamadı. Vakit konumuna göre aransın mı?'**
  String get mosquesLocationFailed;

  /// Vakit konumuyla aramayı onaylayan düğme
  ///
  /// In tr, this message translates to:
  /// **'Ara'**
  String get mosquesSearchAction;

  /// Cami araması için konum izni açıklaması
  ///
  /// In tr, this message translates to:
  /// **'Bulunduğun yerin çevresindeki camileri aramak için konumun bir kez okunur. Konum yalnız açtığın harita uygulamasına iletilir.'**
  String get mosquesPermissionBody;

  /// Hata mesajı
  ///
  /// In tr, this message translates to:
  /// **'Harita uygulaması açılamadı'**
  String get mosquesOpenFailed;

  /// Harita uygulaması seçici başlığı
  ///
  /// In tr, this message translates to:
  /// **'Harita uygulaması'**
  String get mapAppPickerTitle;

  /// Ayarlar satırı
  ///
  /// In tr, this message translates to:
  /// **'Yakındaki camiler için harita'**
  String get settingsMapApp;

  /// Harita uygulaması adı
  ///
  /// In tr, this message translates to:
  /// **'Apple Haritalar'**
  String get mapAppApple;

  /// Harita uygulaması adı
  ///
  /// In tr, this message translates to:
  /// **'Google Haritalar'**
  String get mapAppGoogle;

  /// Harita uygulaması adı
  ///
  /// In tr, this message translates to:
  /// **'Yandex Haritalar'**
  String get mapAppYandex;

  /// Harita uygulaması seçilmemiş
  ///
  /// In tr, this message translates to:
  /// **'Her seferinde sor'**
  String get mapAppAsk;

  /// Araçlar bölüm başlığı
  ///
  /// In tr, this message translates to:
  /// **'Okuma'**
  String get toolsReadingSection;

  /// Araç adı
  ///
  /// In tr, this message translates to:
  /// **'Hutbe'**
  String get toolsSermons;

  /// Araç açıklaması
  ///
  /// In tr, this message translates to:
  /// **'Diyanet\'in haftalık hutbesi'**
  String get toolsSermonsHint;

  /// Hutbe listesi ekran başlığı
  ///
  /// In tr, this message translates to:
  /// **'Hutbeler'**
  String get sermonsTitle;

  /// Hutbe türü
  ///
  /// In tr, this message translates to:
  /// **'Cuma'**
  String get sermonKindFriday;

  /// Hutbe türü
  ///
  /// In tr, this message translates to:
  /// **'Bayram'**
  String get sermonKindEid;

  /// Ana sayfa kartı etiketi
  ///
  /// In tr, this message translates to:
  /// **'Bu haftanın hutbesi'**
  String get sermonThisWeek;

  /// Ana sayfa kartı etiketi
  ///
  /// In tr, this message translates to:
  /// **'Bayram hutbesi'**
  String get sermonEid;

  /// Hutbeyi açan düğme
  ///
  /// In tr, this message translates to:
  /// **'Oku'**
  String get sermonRead;

  /// Okuma ekranı kaynak bağlantısı
  ///
  /// In tr, this message translates to:
  /// **'Kaynak: Diyanet Haber'**
  String get sermonSource;

  /// Okuma ekranı dipnot başlığı
  ///
  /// In tr, this message translates to:
  /// **'Dipnotlar'**
  String get sermonFootnotes;

  /// Okuma ekranı düğmesi
  ///
  /// In tr, this message translates to:
  /// **'Yazıyı küçült'**
  String get sermonTextSmaller;

  /// Okuma ekranı düğmesi
  ///
  /// In tr, this message translates to:
  /// **'Yazıyı büyüt'**
  String get sermonTextLarger;

  /// Hata mesajı
  ///
  /// In tr, this message translates to:
  /// **'Sayfa açılamadı'**
  String get sermonOpenFailed;

  /// Boş liste
  ///
  /// In tr, this message translates to:
  /// **'Henüz hutbe yok'**
  String get sermonsEmpty;

  /// Hata mesajı
  ///
  /// In tr, this message translates to:
  /// **'Hutbeler yüklenemedi. İnternet bağlantınızı kontrol edin.'**
  String get sermonsLoadFailed;

  /// Android bildirim kanalı adı
  ///
  /// In tr, this message translates to:
  /// **'Ezan Vakti Bildirimleri (kısa ton)'**
  String get androidChannelBeepName;

  /// Android bildirim kanalı adı
  ///
  /// In tr, this message translates to:
  /// **'Ezan Vakti Bildirimleri (sessiz)'**
  String get androidChannelSilentName;

  /// Sessiz pencere anahtarı
  ///
  /// In tr, this message translates to:
  /// **'Telefonu da sessize al'**
  String get quietSilencePhone;

  /// Anahtar açıklaması
  ///
  /// In tr, this message translates to:
  /// **'Rahatsız Etme açılır, sessiz vakit bitince kapanır'**
  String get quietSilencePhoneHint;

  /// İzin uyarısı
  ///
  /// In tr, this message translates to:
  /// **'Rahatsız Etme erişimi kapalı. Açmak için dokun.'**
  String get quietSilencePhoneNoAccess;

  /// Satır alt yazısı eki
  ///
  /// In tr, this message translates to:
  /// **'Telefon sessize alınır'**
  String get quietSilencePhoneSuffix;

  /// Cuma satırının alt yazısı, anahtar kapalıyken
  ///
  /// In tr, this message translates to:
  /// **'Kapalı'**
  String get quietOff;

  /// Sessiz vaktin bugünkü başlangıç ve bitiş saati
  ///
  /// In tr, this message translates to:
  /// **'{start} – {end}'**
  String quietTimeRange(String start, String end);

  /// Cuma satırında bu cumanın saat aralığı ya da göreli süreler
  ///
  /// In tr, this message translates to:
  /// **'Cuma {range}'**
  String quietFridayRange(String range);

  /// Cuma satırı mod özeti: sessiz
  ///
  /// In tr, this message translates to:
  /// **'Bildirimler sessiz gelir'**
  String get quietFridayModeSilent;

  /// Cuma satırı mod özeti: hiç gelmez
  ///
  /// In tr, this message translates to:
  /// **'Bildirimler gelmez'**
  String get quietFridayModeSkip;

  /// Diğer vakitler satırının başlığı
  ///
  /// In tr, this message translates to:
  /// **'{prayer} · her gün'**
  String quietEveryDayTitle(String prayer);

  /// Satır mod özeti: sessiz
  ///
  /// In tr, this message translates to:
  /// **'Bildirim sessiz gelir'**
  String get quietRowModeSilent;

  /// Satır mod özeti: hiç gelmez
  ///
  /// In tr, this message translates to:
  /// **'Bildirim gelmez'**
  String get quietRowModeSkip;

  /// Sessiz vakit düzenleme panelinin başlığı
  ///
  /// In tr, this message translates to:
  /// **'{prayer} vakti çevresinde'**
  String quietPanelTitle(String prayer);

  /// Cuma düzenleme panelinin başlığı
  ///
  /// In tr, this message translates to:
  /// **'Cuma öğle vakti çevresinde'**
  String get quietFridayPanelTitle;

  /// Zaman çizgisinin ortasındaki vakit adı ve saati
  ///
  /// In tr, this message translates to:
  /// **'{prayer} {time}'**
  String quietTimelinePrayer(String prayer, String time);

  /// Yeni sessiz vakit panelinin altındaki ekleme düğmesi
  ///
  /// In tr, this message translates to:
  /// **'Ekle'**
  String get quietAddConfirm;

  /// Alarm düzenleme anahtarı
  ///
  /// In tr, this message translates to:
  /// **'Telefonun alarm ses seviyesi'**
  String get alarmUsePhoneVolume;

  /// Alarm düzenleme etiketi
  ///
  /// In tr, this message translates to:
  /// **'Ses seviyesi'**
  String get alarmVolume;

  /// Ses seviyesi yüzdesi
  ///
  /// In tr, this message translates to:
  /// **'%{percent}'**
  String alarmVolumeValue(int percent);

  /// Alarm düzenleme ipucu
  ///
  /// In tr, this message translates to:
  /// **'Alarm çalarken ses tuşları sesi değiştirmez.'**
  String get alarmVolumeHint;

  /// Ayar satırı
  ///
  /// In tr, this message translates to:
  /// **'Alarm şu kadar sonra sussun'**
  String get prefsAlarmRingLimit;

  /// Ayar ipucu
  ///
  /// In tr, this message translates to:
  /// **'Kapatılmayan alarm bu süre sonra ertelenir; erteleme hakkı yoksa susar.'**
  String get prefsAlarmRingLimitHint;

  /// Çalma süresi seçeneği
  ///
  /// In tr, this message translates to:
  /// **'Sınırsız'**
  String get ringLimitUnlimited;

  /// Uyarı
  ///
  /// In tr, this message translates to:
  /// **'Tam ekran alarm izni kapalı. Alarm kilit ekranında açılmaz, yalnız bildirim olarak gelir.'**
  String get fullScreenAlarmOff;

  /// Uyarı
  ///
  /// In tr, this message translates to:
  /// **'Bu telefon uygulamayı arka planda uyutup alarmı geciktirebilir. Ezan Vakti\'yi pil optimizasyonundan çıkar.'**
  String get batteryOptimizationWarning;

  /// Ayarlarda, bildirim çubuğundaki sıradaki vakit anahtarının altındaki pil uyarısı
  ///
  /// In tr, this message translates to:
  /// **'Bu telefon bildirimi geç yenileyebilir. Ezan Vakti\'yi pil optimizasyonundan çıkar.'**
  String get nextPrayerBatteryWarning;

  /// Düğme
  ///
  /// In tr, this message translates to:
  /// **'Bir daha gösterme'**
  String get actionDontShowAgain;

  /// Kıble ekranı bilgisi
  ///
  /// In tr, this message translates to:
  /// **'Bu telefonda pusula yok. Yukarıdaki açıyı kuzeye göre kullan.'**
  String get qiblaCompassUnavailable;

  /// Ayar satırı
  ///
  /// In tr, this message translates to:
  /// **'Bildirim çubuğunda sıradaki vakit'**
  String get prefsNextPrayerNotification;

  /// Ayar ipucu
  ///
  /// In tr, this message translates to:
  /// **'Sıradaki vakit ve geri sayım sürekli görünür; kilit ekranında da.'**
  String get prefsNextPrayerNotificationHint;

  /// İlk açılış izin ekranının başlığı
  ///
  /// In tr, this message translates to:
  /// **'İzinler'**
  String get permissionSetupTitle;

  /// İzin ekranının açıklaması
  ///
  /// In tr, this message translates to:
  /// **'Hatırlatmaların vaktinde gelmesi için.'**
  String get permissionSetupBody;

  /// Bildirim izni satırının alt metni
  ///
  /// In tr, this message translates to:
  /// **'Vakit hatırlatmaları'**
  String get permissionNotificationsHint;

  /// Alarm izni satırının alt metni
  ///
  /// In tr, this message translates to:
  /// **'Sessizde ve kilit ekranında çalar'**
  String get permissionAlarmsHint;

  /// Xiaomi otomatik başlatma satırı
  ///
  /// In tr, this message translates to:
  /// **'Otomatik başlatma'**
  String get permissionAutostart;

  /// Otomatik başlatma satırının alt metni; uygulama adı telefondaki adıyla yazılır
  ///
  /// In tr, this message translates to:
  /// **'Ezan Vakti\'yi listede aç'**
  String get permissionAutostartHint;

  /// Pil optimizasyonu satırı
  ///
  /// In tr, this message translates to:
  /// **'Pil kısıtlaması'**
  String get permissionBattery;

  /// Pil satırının alt metni; uygulama adı telefondaki adıyla yazılır
  ///
  /// In tr, this message translates to:
  /// **'Listede Ezan Vakti\'yi bul, kısıtlamayı kaldır'**
  String get permissionBatteryHint;

  /// Sistem ayarını açan düğme
  ///
  /// In tr, this message translates to:
  /// **'Ayarı aç'**
  String get permissionOpenSetting;

  /// Tamamlanan iznin onay işareti, ekran okuyucu için
  ///
  /// In tr, this message translates to:
  /// **'Tamamlandı'**
  String get permissionDone;

  /// Düğme
  ///
  /// In tr, this message translates to:
  /// **'Devam'**
  String get actionContinue;

  /// QR okuyucuda izin yokken başlık
  ///
  /// In tr, this message translates to:
  /// **'Kamera izni kapalı'**
  String get cameraPermissionOff;

  /// QR okuyucuda izin yokken açıklama
  ///
  /// In tr, this message translates to:
  /// **'Kodu okutmak için kamera izni ver.'**
  String get cameraPermissionOffHint;

  /// Hatırlatıcılar ekranı uyarı bandı
  ///
  /// In tr, this message translates to:
  /// **'Kamera izni kapalı. QR görevli alarm çaldığında kod okutulamaz.'**
  String get cameraPermissionAlarmWarning;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'tr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
