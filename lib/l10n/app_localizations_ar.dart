// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get imsakiyeTitle => 'إمساكية رمضان';

  @override
  String get imsakiyeSources =>
      'تواريخ الشهر: ديانت • أوقات الصلاة: Aladhan (الطريقة والتعديلات المختارة)';

  @override
  String get imsakiyeIncomplete =>
      'تعذر تحميل أوقات الشهر كاملة. تحقق من اتصال الإنترنت وأعد المحاولة.';

  @override
  String get imsakiyeLoadFailed =>
      'تعذر تحميل الإمساكية. تحقق من اتصال الإنترنت وأعد المحاولة.';

  @override
  String get imsakiyeRefreshFailed =>
      'فشل التحديث. تُعرض بيانات الشهر السابقة الكاملة للموقع والإعدادات نفسها.';

  @override
  String get imsakiyeIftar => 'الإفطار';

  @override
  String get imsakiyePeriod => 'فترة رمضان';

  @override
  String get prayerFajr => 'الفجر';

  @override
  String get prayerSunrise => 'الشروق';

  @override
  String get prayerDhuhr => 'الظهر';

  @override
  String get prayerAsr => 'العصر';

  @override
  String get prayerMaghrib => 'المغرب';

  @override
  String get prayerIsha => 'العشاء';

  @override
  String get navPrayerTimes => 'الأوقات';

  @override
  String get navCalendar => 'التقويم';

  @override
  String get navReminders => 'التنبيهات';

  @override
  String get navTools => 'الأدوات';

  @override
  String get actionCancel => 'إلغاء';

  @override
  String get actionSave => 'حفظ';

  @override
  String get actionDelete => 'حذف';

  @override
  String get actionOk => 'حسنًا';

  @override
  String get actionUndo => 'تراجع';

  @override
  String get actionShare => 'مشاركة';

  @override
  String get actionCopy => 'نسخ';

  @override
  String get actionReset => 'إعادة تعيين';

  @override
  String get actionRetry => 'أعد المحاولة';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get settingsGeneral => 'عام';

  @override
  String get settingsAppearance => 'المظهر';

  @override
  String get settingsInfo => 'معلومات';

  @override
  String get settingsNotificationsAndSound => 'التنبيهات والصوت';

  @override
  String get settingsLocation => 'الموقع';

  @override
  String get settingsDataSource => 'مصدر البيانات';

  @override
  String get settingsPrivacy => 'الخصوصية';

  @override
  String get settingsTimeFormat => 'صيغة الوقت';

  @override
  String get settingsQuietWindows => 'أوقات الصمت';

  @override
  String get timeFormatSystem => 'النظام';

  @override
  String get timeFormat24 => '٢٤ ساعة';

  @override
  String get timeFormat12 => '١٢ ساعة';

  @override
  String get settingsAutoLocation => 'تتبع الموقع تلقائيًا';

  @override
  String get settingsAutoLocationHint =>
      'تُحدَّث الأوقات تلقائيًا عند تغيّر مدينتك.';

  @override
  String get toolsTitle => 'الأدوات';

  @override
  String get toolsCalendarSection => 'التقويم';

  @override
  String get toolsCalendar => 'تقويم المواقيت';

  @override
  String get toolsCalendarHint => 'مواقيت الشهر والإمساكية';

  @override
  String get toolsDirection => 'الاتجاه';

  @override
  String get toolsTracking => 'المتابعة';

  @override
  String get toolsQibla => 'القبلة';

  @override
  String get toolsQiblaHint => 'اعثر على اتجاه الكعبة بالبوصلة';

  @override
  String get toolsPrayerTracking => 'متابعة الصلاة';

  @override
  String get toolsPrayerTrackingHint => 'سجّل ما صلّيت واحسب ما فاتك';

  @override
  String get toolsDhikr => 'المسبحة';

  @override
  String get toolsDhikrHint => 'عدّاد مع هدف';

  @override
  String get toolsPrivacyNote =>
      'تعمل القبلة والتقويم والمتابعة والمسبحة على جهازك. تأتي الخطب من خادمنا، ويُفتح البحث عن المساجد في تطبيق الخرائط.';

  @override
  String get qiblaTitle => 'القبلة';

  @override
  String get qiblaFromNorth => 'باتجاه عقارب الساعة من الشمال';

  @override
  String get qiblaNeedsLocation => 'الموقع مطلوب';

  @override
  String get qiblaNeedsLocationHint =>
      'اختر موقعًا أو استخدم GPS لتحديد القبلة.';

  @override
  String get qiblaWaiting => 'في انتظار البوصلة…';

  @override
  String get qiblaCalibrate =>
      'تحتاج البوصلة إلى معايرة. حرّك هاتفك على شكل رقم ثمانية لبضع ثوانٍ.';

  @override
  String get qiblaAligned => 'أنت متجه إلى القبلة';

  @override
  String qiblaTurnRight(Object degrees) {
    return 'استدر $degrees° يمينًا';
  }

  @override
  String qiblaTurnLeft(Object degrees) {
    return 'استدر $degrees° يسارًا';
  }

  @override
  String get trackingTitle => 'متابعة الصلاة';

  @override
  String get trackingLastDays => 'آخر ٧ أيام';

  @override
  String get trackingQadaCounter => 'عدّاد القضاء';

  @override
  String get trackingDone => 'صلّيت';

  @override
  String get trackingQada => 'قضاء';

  @override
  String get trackingEmpty => 'فارغ';

  @override
  String get dhikrTitle => 'المسبحة';

  @override
  String get dhikrTarget => 'الهدف';

  @override
  String get dhikrTapToCount => 'انقر في أي مكان للعد';

  @override
  String dhikrProgress(Object remaining, Object laps) {
    return 'بقي $remaining · الجولة $laps';
  }

  @override
  String dhikrTodayTotal(Object count) {
    return 'اليوم: $count';
  }

  @override
  String get dhikrResetTitle => 'إعادة تعيين العدّاد';

  @override
  String get dhikrResetBody => 'سيُمسح عدد اليوم.';

  @override
  String notificationPrayerNow(Object prayer) {
    return 'دخل وقت $prayer';
  }

  @override
  String notificationPrayerSoon(Object prayer) {
    return 'يقترب وقت $prayer';
  }

  @override
  String notificationMinutesLeft(Object prayer, Object minutes) {
    return 'بقي $minutes دقيقة على $prayer';
  }

  @override
  String notificationDerivedSoon(Object name) {
    return 'يقترب $name';
  }

  @override
  String notificationDerivedMinutesLeft(Object name, Object minutes) {
    return 'بقي $minutes دقيقة على $name';
  }

  @override
  String religiousDayTodayEstimated(Object name) {
    return '$name اليوم. التاريخ محسوب وقد يختلف بيوم عن التقويم الرسمي.';
  }

  @override
  String religiousDayToday(Object name) {
    return '$name اليوم.';
  }

  @override
  String religiousDayTomorrowTitle(Object name) {
    return '$name غدًا';
  }

  @override
  String religiousDayTomorrowBody(Object name) {
    return 'سيُحتفل بـ$name غدًا.';
  }

  @override
  String get derivedIshraq => 'الإشراق';

  @override
  String get derivedIstiwa => 'الزوال (وقت الكراهة)';

  @override
  String get derivedPreMaghrib => 'قبل المغرب (وقت الكراهة)';

  @override
  String get derivedMidnight => 'منتصف الليل الشرعي';

  @override
  String get derivedLastThird => 'الثلث الأخير من الليل';

  @override
  String get derivedIshraqHint => 'ينتهي وقت الكراهة بعد الشروق';

  @override
  String get derivedIstiwaHint => 'يبدأ وقت الكراهة قبل الظهر';

  @override
  String get derivedPreMaghribHint => 'يبدأ وقت الكراهة قبل المغرب';

  @override
  String get derivedMidnightHint => 'منتصف الليل الشرعي';

  @override
  String get derivedLastThirdHint => 'يبدأ وقت التهجد';

  @override
  String get remindersTitle => 'التنبيهات';

  @override
  String get remindersNotifications => 'التنبيهات';

  @override
  String get remindersAlarms => 'المنبهات';

  @override
  String get remindersNoNotifications => 'لا توجد تنبيهات بعد';

  @override
  String get remindersNoNotificationsHint =>
      'أضف تنبيهًا ليصلك تذكير\nفي أوقات الصلاة.';

  @override
  String get remindersNoAlarms => 'لا توجد منبهات بعد';

  @override
  String get remindersNoAlarmsHint => 'أضف منبهًا بوقت ثابت أو مرتبطًا بالصلاة';

  @override
  String remindersCount(Object count) {
    return '$count تنبيهات';
  }

  @override
  String remindersAlarmCount(Object count) {
    return '$count منبهات';
  }

  @override
  String get remindersAddFriday => 'أضف تنبيه صلاة الجمعة';

  @override
  String get reminderFridayLabel => 'صلاة الجمعة';

  @override
  String get reminderOnTime => 'في الوقت';

  @override
  String reminderMinutesBefore(Object minutes) {
    return 'قبل $minutes دقيقة';
  }

  @override
  String get reminderSkippedOnce => 'سيُتخطى هذه المرة فقط';

  @override
  String get reminderOff => 'مغلق';

  @override
  String get reminderScheduleFailed =>
      'تعذّر الجدولة — عدّل واحفظ لإعادة المحاولة';

  @override
  String get quietTitle => 'أوقات الصمت';

  @override
  String get quietIntro =>
      'حول الوقت الذي تختاره تصل تنبيهات الأذان بصمت أو لا تصل إطلاقًا. لا تتأثر منبهاتك بذلك.';

  @override
  String get quietFridaySection => 'صلاة الجمعة';

  @override
  String get quietFridayTitle => 'صامت في صلاة الجمعة';

  @override
  String get quietFridayHint =>
      'تصمت التنبيهات حول ظهر الجمعة. يمكنك تغيير المدد أو إيقافها.';

  @override
  String get quietCustomSection => 'أوقات أخرى';

  @override
  String get quietNoCustom => 'لا توجد أوقات صمت أخرى بعد.';

  @override
  String get quietAddWindow => 'أضف وقت صمت';

  @override
  String get quietMinutesBefore => 'قبل الوقت';

  @override
  String get quietMinutesAfter => 'بعد الوقت';

  @override
  String get quietModeLabel => 'التنبيهات';

  @override
  String get quietModeSilent => 'تصل بصمت';

  @override
  String get quietModeSilentHint => 'يظهر التنبيه دون صوت';

  @override
  String get quietModeSkip => 'لا تصل';

  @override
  String get quietModeSkipHint => 'لا تتم جدولة التنبيه إطلاقًا';

  @override
  String quietWindowSummary(Object before, Object after) {
    return 'قبل $before دقيقة – بعد $after دقيقة';
  }

  @override
  String get quietPrayerLabel => 'الصلاة';

  @override
  String get prefsNewSound => 'صوت التنبيه الجديد';

  @override
  String get soundSystem => 'صوت النظام';

  @override
  String get soundSystemHint => 'صوت التنبيه الافتراضي لجهازك';

  @override
  String get soundBeep => 'تنبيه قصير';

  @override
  String get soundBeepHint => 'نغمة التطبيق القصيرة';

  @override
  String get soundSilent => 'صامت';

  @override
  String get soundSilentHint => 'يظهر التنبيه دون صوت';

  @override
  String get prefsShowInFocus => 'الإظهار في وضع التركيز';

  @override
  String get prefsShowInFocusHint =>
      'لا يؤجل وضع التركيز التنبيهات. هذا لا يتجاوز مفتاح الصامت.';

  @override
  String get prefsReligiousDays => 'الأيام الدينية';

  @override
  String get prefsReligiousDaysHint =>
      'يذكّرك عند المغرب في الليالي المباركة والأعياد. تُحسب التواريخ من التقويم الهجري وقد تختلف بيوم عن الرسمي.';

  @override
  String get prefsReligiousDayEve => 'ذكّرني قبل يوم أيضًا';

  @override
  String get prefsReligiousDayEveHint => 'يرسل تنبيه \"غدًا\" وقت الظهر.';

  @override
  String get alarmAdd => 'إضافة منبه';

  @override
  String get alarmEdit => 'تعديل المنبه';

  @override
  String get alarmFixedTime => 'وقت ثابت';

  @override
  String get alarmAnchored => 'حسب الصلاة';

  @override
  String get alarmRepeat => 'التكرار';

  @override
  String get alarmLabel => 'التسمية';

  @override
  String get alarmLabelHint => 'مثال: السحور';

  @override
  String get alarmSound => 'الصوت';

  @override
  String get alarmSoundDefault => 'افتراضي';

  @override
  String get alarmSoundCustom => 'صوت مخصص';

  @override
  String get alarmSoundPick => 'اختر صوتًا من الجهاز…';

  @override
  String get alarmSoundVolumeNote =>
      'يعمل المنبه بمستوى صوت الرنين والتنبيهات.';

  @override
  String get alarmVibrate => 'الاهتزاز';

  @override
  String get alarmFadeIn => 'رفع الصوت تدريجيًا';

  @override
  String get alarmFadeInHint =>
      'يبدأ المنبه منخفضًا ويصل إلى الصوت الكامل خلال ثوانٍ.';

  @override
  String get alarmSnooze => 'التأجيل';

  @override
  String get alarmSnoozeCount => 'عدد مرات التأجيل';

  @override
  String get alarmSnoozeUnlimited => 'غير محدود';

  @override
  String alarmSnoozeTimes(Object count) {
    return '$count مرات';
  }

  @override
  String get alarmMission => 'مهمة الإيقاف';

  @override
  String get alarmMissionQuestion => 'كيف ستوقف المنبه؟';

  @override
  String get missionNone => 'بدون مهمة';

  @override
  String get missionNoneHint => 'يُوقف بالسحب مباشرة';

  @override
  String get missionMath => 'الرياضيات';

  @override
  String get missionMathHint => 'لا يتوقف قبل حل المسائل';

  @override
  String get missionShake => 'الهز';

  @override
  String get missionShakeHint => 'يُوقف بهز الهاتف';

  @override
  String get missionQr => 'مسح رمز QR';

  @override
  String get missionQrHint => 'لا يتوقف قبل مسح الرمز المحفوظ';

  @override
  String get missionLevel => 'الصعوبة';

  @override
  String get missionLevelEasy => 'سهل';

  @override
  String get missionLevelMedium => 'متوسط';

  @override
  String get missionLevelHard => 'صعب';

  @override
  String get missionLevelExtreme => 'صعب جدًا';

  @override
  String get missionLevelEasyHint => 'سؤال واحد · جمع وطرح';

  @override
  String get missionLevelMediumHint => 'سؤالان · جمع وطرح من رقمين';

  @override
  String get missionLevelHardHint => '3 أسئلة · ضرب رقمين في رقم واحد';

  @override
  String get missionLevelExtremeHint => '3 أسئلة · ضرب رقمين في رقمين';

  @override
  String stopMissionSummaryPlain(String mission, int seconds) {
    return '$mission · $seconds ث';
  }

  @override
  String get alarmEveryDay => 'كل يوم';

  @override
  String get alarmWeekdays => 'أيام الأسبوع';

  @override
  String get alarmWeekend => 'عطلة نهاية الأسبوع';

  @override
  String get alarmRepeatOnce => 'مرة واحدة';

  @override
  String alarmRepeatOnceHint(String day, String time) {
    return 'يرنّ مرة واحدة $day الساعة $time، ثم يتوقف تلقائيًا.';
  }

  @override
  String alarmCopySuffix(String label) {
    return '$label (نسخة)';
  }

  @override
  String get alarmDuplicate => 'نسخ';

  @override
  String get alarmDeleteAction => 'حذف المنبه';

  @override
  String get errorGeneric => 'حدث خطأ ما';

  @override
  String get calendarTitle => 'تقويم الأوقات';

  @override
  String get calendarShare => 'مشاركة التقويم';

  @override
  String get calendarLoading => 'جارٍ تحميل التقويم…';

  @override
  String get calendarShareFailed => 'تعذّر إنشاء صورة التقويم';

  @override
  String calendarDayCount(Object count) {
    return '$count أيام';
  }

  @override
  String get calendarPreviousMonth => 'الشهر السابق';

  @override
  String get calendarNextMonth => 'الشهر التالي';

  @override
  String get calendarMonthUnavailable => 'لم تُنشر أوقات هذا الشهر بعد.';

  @override
  String get upcomingNext => 'التالي';

  @override
  String upcomingNotification(Object prayer) {
    return 'تنبيه $prayer';
  }

  @override
  String get upcomingTomorrow => 'غدًا';

  @override
  String get upcomingToday => 'اليوم';

  @override
  String get snackNotificationAdded => 'تمت إضافة التنبيه';

  @override
  String get snackNotificationUpdated => 'تم تحديث التنبيه';

  @override
  String get snackNotificationDeleted => 'تم حذف التنبيه';

  @override
  String get notificationDeleteAction => 'حذف التنبيه';

  @override
  String get snackNotificationExists => 'هذا التنبيه موجود بالفعل';

  @override
  String get snackAlarmDeleted => 'تم حذف المنبه';

  @override
  String get snackSkipOnce => 'هذه المرة فقط';

  @override
  String get snackUndo => 'تراجع';

  @override
  String get locationAdd => 'إضافة موقع';

  @override
  String get locationUseGps => 'استخدم موقعي';

  @override
  String shareCaption(Object location, Object period) {
    return '$location · أوقات الصلاة لـ$period';
  }

  @override
  String get ramadanIftarCountdown => 'حتى الإفطار';

  @override
  String get ramadanSuhoorCountdown => 'حتى نهاية السحور';

  @override
  String ramadanDay(Object day) {
    return 'رمضان اليوم $day';
  }

  @override
  String get ramadanCalendarTitle => 'إمساكية رمضان';

  @override
  String get ramadanFastingSection => 'متابعة الصيام';

  @override
  String get ramadanFasted => 'صمت';

  @override
  String get ramadanFastMissed => 'قضاء';

  @override
  String get ramadanFastExempt => 'معذور';

  @override
  String get ramadanFastingQada => 'صيام القضاء';

  @override
  String get ramadanSetupTitle => 'تنبيهات رمضان';

  @override
  String get ramadanSetupBody =>
      'هل تريد إضافة تنبيهي السحور (قبل الفجر بـ٤٥ دقيقة) والإفطار؟ ستظهر في قائمة التنبيهات ويمكنك حذفها متى شئت.';

  @override
  String get ramadanSetupAccept => 'أضف';

  @override
  String get ramadanSuhoorLabel => 'السحور';

  @override
  String get ramadanIftarLabel => 'الإفطار';

  @override
  String get ramadanRemindersAdded => 'تمت إضافة تنبيهي السحور والإفطار';

  @override
  String get locationsTitle => 'المواقع';

  @override
  String get locationsLoading => 'جارٍ تحميل المواقع…';

  @override
  String locationsLoadFailed(Object error) {
    return 'تعذّر تحميل المواقع: $error';
  }

  @override
  String get locationsEmpty => 'لم تتم إضافة مواقع بعد';

  @override
  String get locationsEmptyHint => 'ابحث عن قضائك أو استخدم موقعك';

  @override
  String get locationsLongPressHint =>
      'اضغط مطولاً على الصف لحذف موقع غير نشط.';

  @override
  String get locationActive => 'نشط';

  @override
  String get locationAddTitle => 'إضافة موقع';

  @override
  String get locationEditTitle => 'تعديل الموقع';

  @override
  String get locationSearchPlaceholder => 'ابحث عن محافظة أو قضاء...';

  @override
  String get locationSearchNoResult =>
      'لا توجد نتائج.\nتحقق من اسم المحافظة أو القضاء.';

  @override
  String get locationGettingPosition => 'جارٍ تحديد الموقع…';

  @override
  String get locationPermissionTitle => 'إذن الموقع';

  @override
  String get locationPermissionBody =>
      'يلزم إذن الموقع للعثور على قضائك وعرض أوقاته. يُستخدم موقعك فقط للعثور على أقرب قضاء.';

  @override
  String get locationPermissionAllow => 'اسمح';

  @override
  String get locationServicesOff => 'خدمات الموقع مغلقة. يرجى تشغيلها.';

  @override
  String get locationPermissionDenied =>
      'تم رفض إذن الموقع نهائيًا. امنحه من الإعدادات.';

  @override
  String get locationUpdated => 'تم تحديث الموقع';

  @override
  String get locationCustomName => 'اسم مخصص (اختياري)';

  @override
  String get locationCustomNameHint => 'مثال: المنزل، العمل';

  @override
  String get locationChange => 'تغيير';

  @override
  String locationUndoFailed(Object error) {
    return 'تعذّر التراجع: $error';
  }

  @override
  String get widgetTomorrow => 'غدًا';

  @override
  String get widgetStale => 'غير محدّث';

  @override
  String get widgetOpenApp => 'افتح التطبيق لمعرفة الأوقات';

  @override
  String get widgetKerahat => 'وقت الكراهة';

  @override
  String get widgetKerahatSoon => 'حتى وقت الكراهة';

  @override
  String get widgetUpdateApp => 'يرجى تحديث التطبيق';

  @override
  String siriAnswer(Object prayer, Object time, Object remaining) {
    return '$prayer في $time، بقي $remaining.';
  }

  @override
  String durationHourMinute(Object hours, Object minutes) {
    return '$hours ساعة و$minutes دقيقة';
  }

  @override
  String durationHour(Object hours) {
    return '$hours ساعة';
  }

  @override
  String durationMinute(Object minutes) {
    return '$minutes دقيقة';
  }

  @override
  String get hijriMuharram => 'محرم';

  @override
  String get hijriSafar => 'صفر';

  @override
  String get hijriRabiAwwal => 'ربيع الأول';

  @override
  String get hijriRabiThani => 'ربيع الآخر';

  @override
  String get hijriJumadaAwwal => 'جمادى الأولى';

  @override
  String get hijriJumadaThani => 'جمادى الآخرة';

  @override
  String get hijriRajab => 'رجب';

  @override
  String get hijriShaban => 'شعبان';

  @override
  String get hijriRamadan => 'رمضان';

  @override
  String get hijriShawwal => 'شوال';

  @override
  String get hijriDhulQadah => 'ذو القعدة';

  @override
  String get hijriDhulHijjah => 'ذو الحجة';

  @override
  String get religiousNewYear => 'رأس السنة الهجرية';

  @override
  String get religiousAshura => 'عاشوراء';

  @override
  String get religiousMawlid => 'المولد النبوي';

  @override
  String get religiousRegaib => 'ليلة الرغائب';

  @override
  String get religiousMiraj => 'ليلة الإسراء والمعراج';

  @override
  String get religiousBaraat => 'ليلة البراءة';

  @override
  String get religiousRamadanStart => 'بداية رمضان';

  @override
  String get religiousQadr => 'ليلة القدر';

  @override
  String get religiousEidFitr => 'عيد الفطر';

  @override
  String get religiousArafah => 'يوم عرفة';

  @override
  String get religiousEidAdha => 'عيد الأضحى';

  @override
  String get calcTuneHint =>
      'حرّك الأوقات بضع دقائق لتطابق تقويمك. تستخدم التنبيهات والمنبهات والأداة الأوقات المعدّلة.';

  @override
  String minutesShort(Object minutes) {
    return '$minutes د';
  }

  @override
  String get offlineFresh => 'البيانات محدّثة';

  @override
  String get offlineShouldUpdate => 'ينبغي تحديث البيانات';

  @override
  String get offlineTooOld => 'البيانات قديمة جدًا، يلزم التحديث';

  @override
  String get offlineNoData => 'لا توجد بيانات';

  @override
  String get offlineNoConnection =>
      'لا يوجد اتصال بالإنترنت. يتم عرض البيانات المحفوظة.';

  @override
  String get offlineFetchFailed => 'تعذّر جلب البيانات. يرجى التحقق من اتصالك.';

  @override
  String get offlineUpdateFailed => 'فشل التحديث. يتم عرض البيانات المحفوظة.';

  @override
  String errorDataLoad(Object error) {
    return 'خطأ أثناء تحميل البيانات: $error';
  }

  @override
  String errorLocationChange(Object error) {
    return 'تعذّر تغيير الموقع: $error';
  }

  @override
  String errorGpsRefresh(Object error) {
    return 'فشل تحديث GPS: $error';
  }

  @override
  String gpsUpdated(Object location) {
    return 'تم تحديث موقع GPS: $location';
  }

  @override
  String get errorParseFormat =>
      'قد تكون صيغة البيانات تغيّرت. يرجى تحديث التطبيق.';

  @override
  String get loading => 'جارٍ التحميل…';

  @override
  String get today => 'اليوم';

  @override
  String get nextLabel => 'التالي';

  @override
  String get alarmQrRequired => 'امسح أو اكتب رمزًا لمهمة QR';

  @override
  String get alarmPickSavedCode => 'اختر من الرموز المحفوظة';

  @override
  String get alarmAnchorQuestion => 'مرتبط بأي صلاة؟';

  @override
  String get alarmBefore => 'قبل';

  @override
  String get alarmAfter => 'بعد';

  @override
  String get alarmBeforePrayer => 'قبل الصلاة';

  @override
  String get alarmAfterPrayer => 'بعد الصلاة';

  @override
  String get alarmSoundImportFailed => 'تعذّر استيراد ملف الصوت';

  @override
  String get alarmSnoozeMinutes => 'مدة التأجيل';

  @override
  String get qrSaveTitle => 'حفظ الرمز في المكتبة';

  @override
  String get qrSaveHint => 'مثال: مرآة الحمام';

  @override
  String get qrLibraryEmpty => 'لا توجد رموز محفوظة — احفظ رمزًا بعد مسحه';

  @override
  String get qrRenameTitle => 'إعادة تسمية الرمز';

  @override
  String get qrInUseTitle => 'الرمز قيد الاستخدام';

  @override
  String qrInUseBody(Object alarms) {
    return 'تستخدم هذه المنبهات الرمز كمهمة: $alarms. حذفه من المكتبة لا يعطّل المنبه لكن لن تتمكن من اختياره مجددًا.';
  }

  @override
  String get qrDeleteAnyway => 'احذف على أي حال';

  @override
  String get qrDefaultName => 'رمز QR';

  @override
  String get qrFieldHint => 'امسح أو اكتب الرمز';

  @override
  String get qrScanTooltip => 'امسح الرمز';

  @override
  String get qrFieldNote =>
      'الصق الرمز بعيدًا عن سريرك: باب الحمام، المطبخ. لا يتوقف المنبه إلا بمسح هذا الرمز.';

  @override
  String get stopJustNow => 'قبل قليل';

  @override
  String stopMinutesAgo(Object minutes) {
    return 'قبل $minutes د';
  }

  @override
  String stopSnoozeLeft(Object count) {
    return 'بقي $count';
  }

  @override
  String get stopDoMission => 'نفّذ المهمة';

  @override
  String stopReturnsIn(Object countdown) {
    return 'سيعود المنبه بعد $countdown إن لم تختر';
  }

  @override
  String stopClosesIn(Object countdown) {
    return 'سيُغلق بعد $countdown إن لم تلمس';
  }

  @override
  String get missionTimeUp => 'انتهى الوقت، سيعود المنبه';

  @override
  String get missionCountdownNote => 'يعود المنبه عند انتهاء الوقت';

  @override
  String get missionCloseCompletely => 'أوقف المنبه تمامًا';

  @override
  String get missionWrongAnswer => 'خطأ، حاول مرة أخرى.';

  @override
  String get missionShakeDone => 'اكتمل';

  @override
  String get qrMissionNoCode => 'لا يوجد رمز QR محفوظ لهذا المنبه.';

  @override
  String get qrMissionNoCodeHint =>
      'عدّل المنبه لإضافة رمز، أو استخدم مخرج الطوارئ.';

  @override
  String get qrMissionMismatch => 'تم مسح رمز مختلف';

  @override
  String get qrMissionScanSaved => 'امسح الرمز الذي حفظته';

  @override
  String get qrMissionFindCode =>
      'اعثر على الرمز الذي حفظته عند ضبط المنبه وامسحه.';

  @override
  String get qrMissionAimCamera => 'وجّه الكاميرا نحو الرمز.';

  @override
  String get abortDismissing => 'أنا أوقف المنبه';

  @override
  String get abortDismissingHard => 'أوقف المنبه دون تنفيذ المهمة';

  @override
  String get abortTitle => 'أنت توقف المنبه دون تنفيذ المهمة.';

  @override
  String get abortMaxLevel => 'المخرج في أصعب مستوى؛ لن يزداد صعوبة.';

  @override
  String get abortHarderNext => 'في المرة القادمة سيكون المخرج أصعب.';

  @override
  String abortTypePhrase(Object phrase) {
    return 'اكتب هذا حرفيًا: ”$phrase“';
  }

  @override
  String get abortPhraseHint => 'اكتب الجملة';

  @override
  String get abortHoldToClose => 'اضغط مطولًا ٣ ثوانٍ للإيقاف';

  @override
  String get remindersAddButton => 'أضف تنبيهًا';

  @override
  String get remindersTimeSection => 'وقت التنبيه';

  @override
  String get remindersNew => 'تنبيه جديد';

  @override
  String get remindersEdit => 'تعديل التنبيه';

  @override
  String get remindersWhen => 'متى؟';

  @override
  String get remindersPrayerGroup => 'أوقات الصلاة';

  @override
  String get remindersDerivedGroup => 'أوقات محسوبة';

  @override
  String get remindersDerivedExplain =>
      'هذه ليست أوقات أذان؛ تُحسب من الشروق والظهر والمغرب.';

  @override
  String get remindersFormulaIshraq => 'بعد الشروق بـ 45 دقيقة';

  @override
  String get remindersFormulaIstiwa => 'قبل الظهر بـ 10 دقائق';

  @override
  String get remindersFormulaPreMaghrib => 'قبل المغرب بـ 45 دقيقة';

  @override
  String get remindersFormulaMidnight =>
      'منتصف ما بين المغرب وفجر اليوم التالي';

  @override
  String get remindersFormulaLastThird =>
      'بداية الثلث الأخير من الليل بين المغرب وفجر اليوم التالي';

  @override
  String remindersTodayAt(String time) {
    return 'اليوم $time';
  }

  @override
  String remindersNextPreview(String day, String time) {
    return 'التالي: $day $time';
  }

  @override
  String get remindersDaysSection => 'الأيام';

  @override
  String get remindersLabelSection => 'التسمية (اختياري)';

  @override
  String get remindersOnTimeOption => 'في الوقت';

  @override
  String get remindersBeforeOption => 'قبله';

  @override
  String get remindersPickMinutes => 'اختر الدقائق';

  @override
  String get remindersMinOffsetError => 'يجب أن يكون قبل دقيقة على الأقل';

  @override
  String remindersMaxOffsetError(String max) {
    return 'يمكنك إضافة تنبيه قبل هذه الصلاة بحد أقصى $max.';
  }

  @override
  String get remindersLongPressHint => 'اضغط مطولاً على الصف لحذفه.';

  @override
  String get remindersIntro =>
      'لكل صلاة يمكنك التذكير في وقتها أو قبلها بدقائق.';

  @override
  String get alarmsLongPressHint =>
      'اضغط مطولاً على الصف لنسخ المنبه أو حذفه. استخدم «تراجع» لاستعادة المنبه المحذوف.';

  @override
  String get alarmsRescheduleNote =>
      'تُعاد جدولة المنبهات مع تحديث بيانات الأوقات.';

  @override
  String get alarmsUnsupported =>
      'تتطلب المنبهات الصوتية iOS 26.1 أو أحدث. ستظهر منبهاتك هنا بعد التحديث.';

  @override
  String alarmsUnsupportedKept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم الاحتفاظ بـ $count منبهًا محفوظًا.',
      one: 'تم الاحتفاظ بمنبه محفوظ واحد.',
    );
    return '$_temp0';
  }

  @override
  String get alarmsNeedPermission => 'يلزم الإذن حتى ترن المنبهات.';

  @override
  String get permissionGrant => 'امنح الإذن';

  @override
  String get notificationsNeedPermission => 'يلزم منح الإذن لتلقي التنبيهات.';

  @override
  String get exactAlarmOff => 'المنبهات الدقيقة معطلة. قد تتأخر التنبيهات.';

  @override
  String get actionOpen => 'افتح';

  @override
  String alarmDeleted(Object label) {
    return 'تم حذف المنبه $label';
  }

  @override
  String get alarmTurnedOff => 'تم إيقاف المنبه';

  @override
  String snoozeUntil(Object time) {
    return 'سيرن في $time';
  }

  @override
  String get themeDark => 'داكن';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeSystem => 'النظام';

  @override
  String get themeLabel => 'السمة';

  @override
  String get appearanceTimeColor => 'اللون حسب الوقت';

  @override
  String get appearanceTimeColorOn => 'تتغير الخلفية خلال اليوم';

  @override
  String get appearanceTimeColorOff => 'اختر لوحة ثابتة';

  @override
  String get settingsVersionLoading => 'جارٍ تحميل الإصدار…';

  @override
  String settingsVersion(Object version) {
    return 'الإصدار $version';
  }

  @override
  String get settingsFooter =>
      'تُحفظ الأوقات على جهازك؛ لا يصل إلى الخادم سوى البحث عن القضاء وتحديد الموقع.';

  @override
  String get privacyBody =>
      'يبقى موقعك والأقضية المحفوظة على جهازك. يُرسل نص البحث وإحداثية تقريبية (~100 م) لتحديد القضاء إلى خادم الأوقات الخاص بنا فقط؛ ولا يخزنها ولا يربطها بهويتك. تأتي أوقات الصلاة من رئاسة الشؤون الدينية (ديانت). عند البحث عن المساجد القريبة، تُرسل الإحداثيات فقط إلى تطبيق الخرائط الذي تفتحه.';

  @override
  String get privacyFullPolicy => 'قراءة السياسة كاملة';

  @override
  String dstSummer(Object offset) {
    return 'التوقيت الصيفي مفعّل ($offset)';
  }

  @override
  String dstWinter(Object offset) {
    return 'التوقيت الشتوي مفعّل ($offset)';
  }

  @override
  String get weekdayShortMon => 'إث';

  @override
  String get weekdayShortTue => 'ثل';

  @override
  String get weekdayShortWed => 'أر';

  @override
  String get weekdayShortThu => 'خم';

  @override
  String get weekdayShortFri => 'جم';

  @override
  String get weekdayShortSat => 'سب';

  @override
  String get weekdayShortSun => 'أح';

  @override
  String get weekdayLetterMon => 'إث';

  @override
  String get weekdayLetterTue => 'ثل';

  @override
  String get weekdayLetterWed => 'أر';

  @override
  String get weekdayLetterThu => 'خم';

  @override
  String get weekdayLetterFri => 'جم';

  @override
  String get weekdayLetterSat => 'سب';

  @override
  String get weekdayLetterSun => 'أح';

  @override
  String offsetMinutes(Object sign, Object minutes) {
    return '$sign$minutes د';
  }

  @override
  String snoozeRingsAt(Object time) {
    return 'سيرن في $time';
  }

  @override
  String get snoozeBadgeLabel => 'مؤجل';

  @override
  String snoozeBadgeSemantics(Object time) {
    return 'مؤجل، سيرن في $time، انقر للخيارات';
  }

  @override
  String errorGenericWith(Object error) {
    return 'خطأ: $error';
  }

  @override
  String locationDeleted(Object location) {
    return 'تم حذف $location';
  }

  @override
  String get locationDeleteAction => 'حذف الموقع';

  @override
  String get androidChannelName => 'إشعارات أوقات الصلاة';

  @override
  String get androidChannelDescription => 'إشعارات تنبّهك بأوقات الصلاة';

  @override
  String missionSnoozeAction(int minutes, int count) {
    return 'تأجيل $minutes دقيقة · $count متبقّية';
  }

  @override
  String get appName => 'أوقات الصلاة والمنبه';

  @override
  String get alarmAnchorLabel => 'الصلاة';

  @override
  String offsetRangeHint(int max) {
    return '1 - $max دقيقة';
  }

  @override
  String stopSnoozeAction(int minutes) {
    return 'تأجيل · $minutes دقيقة';
  }

  @override
  String get actionBack => 'رجوع';

  @override
  String get locationAutoDetect => 'تحديد موقعي تلقائيًا';

  @override
  String locationsCount(int count) {
    return '$count مواقع';
  }

  @override
  String get countdownLessThanMinute => '<1د';

  @override
  String countdownMinutesShort(int minutes) {
    return '$minutesد';
  }

  @override
  String countdownHourMinuteShort(int hours, int minutes) {
    return '$hoursس $minutesد';
  }

  @override
  String get missionShakeRemaining => 'مرات أخرى';

  @override
  String get alarmFixedSection => 'الوقت';

  @override
  String get alarmTimingSection => 'التوقيت';

  @override
  String get alarmExactTime => 'في الوقت تمامًا';

  @override
  String alarmSnoozeMinutesOption(int minutes) {
    return '$minutes دقيقة';
  }

  @override
  String get alarmDefaultLabel => 'منبه';

  @override
  String get soundFileTypeLabel => 'صوت';

  @override
  String get stopHeadline => 'تم إيقاف المنبه';

  @override
  String get stopSnoozedHeadline => 'تم تأجيل المنبه';

  @override
  String stopRingsAt(String time) {
    return 'يرن في $time';
  }

  @override
  String stopSnoozedCount(Object count) {
    return 'أُجّل ×$count';
  }

  @override
  String get stopCloseAlarm => 'إيقاف المنبه';

  @override
  String stopNextPrayer(String prayer, String time, String remaining) {
    return 'التالي $prayer · $time · $remaining';
  }

  @override
  String stopMissionSummary(String mission, String level, int seconds) {
    return '$mission · $level · $seconds ث';
  }

  @override
  String get missionAnswerHint => 'الإجابة';

  @override
  String get missionFinish => 'إنهاء';

  @override
  String get missionConfirm => 'تأكيد';

  @override
  String missionAbortWait(int seconds) {
    return 'انتظر: $seconds ث';
  }

  @override
  String get qrScannerTitle => 'امسح الرمز';

  @override
  String get qrTorchOn => 'تشغيل الفلاش';

  @override
  String get qrTorchOff => 'إطفاء الفلاش';

  @override
  String get qrSectionLabel => 'رمز QR';

  @override
  String get locationTypeGps => 'موقع GPS';

  @override
  String get locationTypeManual => 'يدوي';

  @override
  String locationSaveFailed(String error) {
    return 'تعذّر الحفظ: $error';
  }

  @override
  String get versionUnknown => 'غير معروف';

  @override
  String get errorLocationPermission => 'إذن الموقع مطلوب';

  @override
  String reminderMinutesAfter(int minutes) {
    return 'بعد $minutes دقيقة';
  }

  @override
  String get reminderTimeUnavailable =>
      'يلزم توفر أوقات الصلاة لحساب موعد المنبه';

  @override
  String get reminderSort => 'ترتيب';

  @override
  String get reminderSortCustom => 'ترتيب مخصص';

  @override
  String get reminderSortNextFire => 'حسب الموعد القادم';

  @override
  String get reminderSortName => 'حسب الاسم';

  @override
  String get reminderReorder => 'تعديل الترتيب';

  @override
  String get reminderReorderDone => 'إنهاء الترتيب';

  @override
  String get reminderReorderHint => 'اسحب المقبض لتغيير الترتيب.';

  @override
  String get reminderOrderSaveFailed => 'تعذر حفظ الترتيب. حاول مرة أخرى.';

  @override
  String get reminderOrderLoadFailed =>
      'تعذر تحميل الترتيب المحفوظ. أعد فتح الشاشة.';

  @override
  String durationHoursShort(int hours) {
    return '$hours س';
  }

  @override
  String durationDaysShort(int days) {
    return '$days ي';
  }

  @override
  String reminderBeforeDuration(String duration) {
    return 'قبل $duration';
  }

  @override
  String reminderAfterDuration(String duration) {
    return 'بعد $duration';
  }

  @override
  String quietWindowDurationSummary(String before, String after) {
    return 'قبل $before – بعد $after';
  }

  @override
  String get quietWindowDeleteAction => 'حذف وقت الصمت';

  @override
  String get quietWindowDeleted => 'تم حذف وقت الصمت';

  @override
  String durationAgo(String duration) {
    return 'منذ $duration';
  }

  @override
  String notificationDurationLeft(String name, String duration) {
    return 'متبقي $duration على $name';
  }

  @override
  String get kerahatBandLabel => 'وقت الكراهة';

  @override
  String get kerahatSoonBandLabel => 'حتى وقت الكراهة';

  @override
  String get kerahatAfterSunrise => 'بعد الشروق';

  @override
  String get kerahatBeforeDhuhr => 'قبل الظهر';

  @override
  String get kerahatBeforeMaghrib => 'قبل الغروب';

  @override
  String kerahatTimeRange(String start, String end) {
    return '$start–$end';
  }

  @override
  String get kerahatSheetTitle => 'أوقات الكراهة';

  @override
  String get kerahatApproximation =>
      'تُحسب هذه الفترات في المناطق المعتدلة تقريبًا بـ 45/10/45 دقيقة.';

  @override
  String get kerahatExceptions =>
      'قد تختلف الأحكام حسب نوع الصلاة والمذهب. يجوز أداء فرض عصر ذلك اليوم أثناء غروب الشمس.';

  @override
  String get kerahatSourceName =>
      'المصدر: المجلس الأعلى للشؤون الدينية في ديانت';

  @override
  String get alarmChangeFailed => 'تعذّر إكمال تغيير المنبّه. حاول مجددًا.';

  @override
  String get alarmCancellationPending => 'تعذّر إزالة المنبّه من الجهاز';

  @override
  String get settingsPrayerTune => 'تعديل الأوقات';

  @override
  String get dataSourceDiyanet => 'رئاسة الشؤون الدينية (ديانت)';

  @override
  String placeAliasIncluded(String alias) {
    return 'يشمل $alias';
  }

  @override
  String get locationNeedsInternet => 'إضافة موقع تتطلب اتصالاً بالإنترنت.';

  @override
  String get locationNoCoverage =>
      'هذه المنطقة غير مدعومة بعد؛ ابحث عن قضائك واختره.';

  @override
  String locationGpsConfirm(String place) {
    return 'ستُعرض الأوقات لـ $place';
  }

  @override
  String get actionConfirm => 'تأكيد';

  @override
  String get locationEditChangeDistrict => 'تغيير القضاء';

  @override
  String get migrationTitle => 'تحقق من مواقعك';

  @override
  String get migrationIntro =>
      'أوقات الصلاة تأتي الآن من جداول الأقضية لدى ديانت. اختر القضاء الصحيح للمواقع المحفوظة أدناه.';

  @override
  String get migrationAmbiguousHint =>
      'هناك أكثر من تطابق؛ اختر القضاء الصحيح.';

  @override
  String get migrationUnsupported => 'هذا الموقع لم يعد مدعومًا.';

  @override
  String get migrationSearchOther => 'ابحث عن قضاء آخر';

  @override
  String get migrationActiveCannotDelete =>
      'لا يمكن حذف الموقع النشط؛ اختر قضاءً.';

  @override
  String get locationNeedsVerification =>
      'يحتاج هذا الموقع إلى التحقق من قضائه. اتصل بالإنترنت وحاول مجددًا.';

  @override
  String get actionSelect => 'اختيار';

  @override
  String get osmDistrictAttribution =>
      'إحداثيات الأقضية © مساهمو OpenStreetMap';

  @override
  String get dailyVerseTitle => 'آية اليوم';

  @override
  String get dailyHadithTitle => 'حديث اليوم';

  @override
  String get dailyPrayerTitle => 'دعاء اليوم';

  @override
  String get dailyContentCopied => 'تم النسخ';

  @override
  String get toolsMosques => 'المساجد القريبة';

  @override
  String get toolsMosquesHint => 'ابحث في تطبيق الخرائط';

  @override
  String get mosqueSearchQuery => 'مسجد';

  @override
  String mosquesByPrayerLocation(String place) {
    return 'حول موقع المواقيت ($place)';
  }

  @override
  String get mosquesByCurrentLocation => 'حول موقعي الحالي';

  @override
  String get mosquesLocationFailed =>
      'تعذّر تحديد موقعك. هل تريد البحث حول موقع المواقيت بدلًا من ذلك؟';

  @override
  String get mosquesSearchAction => 'ابحث';

  @override
  String get mosquesPermissionBody =>
      'للبحث عن المساجد من حولك، يُقرأ موقعك مرة واحدة ويُرسل فقط إلى تطبيق الخرائط الذي تفتحه.';

  @override
  String get mosquesOpenFailed => 'تعذّر فتح تطبيق الخرائط';

  @override
  String get mapAppPickerTitle => 'تطبيق الخرائط';

  @override
  String get settingsMapApp => 'تطبيق الخرائط للمساجد القريبة';

  @override
  String get mapAppApple => 'خرائط Apple';

  @override
  String get mapAppGoogle => 'خرائط Google';

  @override
  String get mapAppYandex => 'خرائط Yandex';

  @override
  String get mapAppAsk => 'اسأل في كل مرة';

  @override
  String get toolsReadingSection => 'القراءة';

  @override
  String get toolsSermons => 'الخطب';

  @override
  String get toolsSermonsHint => 'الخطبة الأسبوعية من رئاسة الشؤون الدينية';

  @override
  String get sermonsTitle => 'الخطب';

  @override
  String get sermonKindFriday => 'الجمعة';

  @override
  String get sermonKindEid => 'العيد';

  @override
  String get sermonThisWeek => 'خطبة هذا الأسبوع';

  @override
  String get sermonEid => 'خطبة العيد';

  @override
  String get sermonRead => 'اقرأ';

  @override
  String get sermonSource => 'المصدر: Diyanet Haber';

  @override
  String get sermonFootnotes => 'الحواشي';

  @override
  String get sermonTextSmaller => 'تصغير النص';

  @override
  String get sermonTextLarger => 'تكبير النص';

  @override
  String get sermonOpenFailed => 'تعذّر فتح الصفحة';

  @override
  String get sermonsEmpty => 'لا توجد خطب بعد';

  @override
  String get sermonsLoadFailed =>
      'تعذّر تحميل الخطب. تحقق من اتصالك بالإنترنت.';

  @override
  String get androidChannelBeepName => 'تنبيهات Ezan Vakti (نغمة قصيرة)';

  @override
  String get androidChannelSilentName => 'تنبيهات Ezan Vakti (صامتة)';

  @override
  String get quietSilencePhone => 'إسكات الهاتف أيضًا';

  @override
  String get quietSilencePhoneHint =>
      'يُفعَّل وضع عدم الإزعاج ويتوقف عند انتهاء وقت الصمت';

  @override
  String get quietSilencePhoneNoAccess =>
      'الوصول إلى وضع عدم الإزعاج متوقف. اضغط للسماح.';

  @override
  String get quietSilencePhoneSuffix => 'يُسكَت الهاتف';

  @override
  String get quietOff => 'متوقف';

  @override
  String quietTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String quietFridayRange(String range) {
    return 'الجمعة $range';
  }

  @override
  String get quietFridayModeSilent => 'تصل التنبيهات بصمت';

  @override
  String get quietFridayModeSkip => 'لا تصل التنبيهات';

  @override
  String quietEveryDayTitle(String prayer) {
    return '$prayer · كل يوم';
  }

  @override
  String get quietRowModeSilent => 'يصل التنبيه بصمت';

  @override
  String get quietRowModeSkip => 'لا يصل التنبيه';

  @override
  String quietPanelTitle(String prayer) {
    return 'حول وقت $prayer';
  }

  @override
  String get quietFridayPanelTitle => 'حول وقت ظهر الجمعة';

  @override
  String quietTimelinePrayer(String prayer, String time) {
    return '$prayer $time';
  }

  @override
  String get quietAddConfirm => 'إضافة';

  @override
  String get alarmUsePhoneVolume => 'مستوى صوت المنبه في الهاتف';

  @override
  String get alarmVolume => 'مستوى الصوت';

  @override
  String alarmVolumeValue(int percent) {
    return '$percent٪';
  }

  @override
  String get alarmVolumeHint =>
      'لا تغيّر أزرار الصوت مستوى الصوت أثناء رنين المنبه.';

  @override
  String get prefsAlarmRingLimit => 'إسكات المنبه بعد';

  @override
  String get prefsAlarmRingLimitHint =>
      'يُؤجَّل المنبه غير المُطفأ بعد هذه المدة، وإن لم يتبقَّ تأجيل يتوقف.';

  @override
  String get ringLimitUnlimited => 'أبدًا';

  @override
  String get fullScreenAlarmOff =>
      'إذن المنبه بملء الشاشة متوقف. لن يظهر المنبه على شاشة القفل، بل كتنبيه فقط.';

  @override
  String get batteryOptimizationWarning =>
      'قد يُنيم هذا الهاتف التطبيق ويؤخر المنبه. استثنِ Ezan Vakti من تحسين البطارية.';

  @override
  String get nextPrayerBatteryWarning =>
      'قد يتأخر هذا الهاتف في تحديث الإشعار. استثنِ Ezan Vakti من تحسين البطارية.';

  @override
  String get actionDontShowAgain => 'لا تعرض مجددًا';

  @override
  String get qiblaCompassUnavailable =>
      'لا توجد بوصلة في هذا الهاتف. استخدم الزاوية أعلاه مقيسة من الشمال.';

  @override
  String get prefsNextPrayerNotification => 'الصلاة القادمة في شريط الإشعارات';

  @override
  String get prefsNextPrayerNotificationHint =>
      'تبقى الصلاة القادمة والعد التنازلي ظاهرين، وعلى شاشة القفل أيضًا.';

  @override
  String get permissionSetupTitle => 'الأذونات';

  @override
  String get permissionSetupBody => 'لتصلك التذكيرات في وقتها.';

  @override
  String get permissionNotificationsHint => 'تذكيرات أوقات الصلاة';

  @override
  String get permissionAlarmsHint => 'يرن في الوضع الصامت وعلى شاشة القفل';

  @override
  String get permissionAutostart => 'التشغيل التلقائي';

  @override
  String get permissionAutostartHint =>
      'فعّل «أوقات الصلاة والمنبه» في القائمة';

  @override
  String get permissionBattery => 'قيود البطارية';

  @override
  String get permissionBatteryHint =>
      'ابحث عن «أوقات الصلاة والمنبه» في القائمة وأزل القيود';

  @override
  String get permissionOpenSetting => 'افتح الإعداد';

  @override
  String get permissionDone => 'تم';

  @override
  String get actionContinue => 'متابعة';

  @override
  String get cameraPermissionOff => 'إذن الكاميرا متوقف';

  @override
  String get cameraPermissionOffHint => 'امنح إذن الكاميرا لمسح الرمز.';

  @override
  String get cameraPermissionAlarmWarning =>
      'إذن الكاميرا متوقف. لن يمكن مسح الرمز عند رنين منبه بمهمة QR.';
}
