// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get imsakiyeTitle => 'Ramadan timetable';

  @override
  String get imsakiyeSources =>
      'Month dates: Diyanet • Prayer times: Aladhan (selected method and adjustments)';

  @override
  String get imsakiyeIncomplete =>
      'The full month could not be loaded. Check your internet connection and retry.';

  @override
  String get imsakiyeLoadFailed =>
      'The Ramadan timetable could not be loaded. Check your internet connection and retry.';

  @override
  String get imsakiyeRefreshFailed =>
      'Refresh failed. The previous complete month for the same location and settings is shown.';

  @override
  String get imsakiyeIftar => 'Iftar';

  @override
  String get imsakiyePeriod => 'Ramadan period';

  @override
  String get prayerFajr => 'Fajr';

  @override
  String get prayerSunrise => 'Sunrise';

  @override
  String get prayerDhuhr => 'Dhuhr';

  @override
  String get prayerAsr => 'Asr';

  @override
  String get prayerMaghrib => 'Maghrib';

  @override
  String get prayerIsha => 'Isha';

  @override
  String get navPrayerTimes => 'Times';

  @override
  String get navCalendar => 'Calendar';

  @override
  String get navReminders => 'Reminders';

  @override
  String get navTools => 'Tools';

  @override
  String get actionCancel => 'Cancel';

  @override
  String get actionSave => 'Save';

  @override
  String get actionDelete => 'Delete';

  @override
  String get actionOk => 'OK';

  @override
  String get actionUndo => 'Undo';

  @override
  String get actionShare => 'Share';

  @override
  String get actionCopy => 'Copy';

  @override
  String get actionReset => 'Reset';

  @override
  String get actionRetry => 'Try again';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsGeneral => 'General';

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsInfo => 'Info';

  @override
  String get settingsNotificationsAndSound => 'Notifications & sound';

  @override
  String get settingsLocation => 'Location';

  @override
  String get settingsDataSource => 'Data source';

  @override
  String get settingsPrivacy => 'Privacy';

  @override
  String get settingsTimeFormat => 'Time format';

  @override
  String get settingsQuietWindows => 'Quiet times';

  @override
  String get timeFormatSystem => 'System';

  @override
  String get timeFormat24 => '24-hour';

  @override
  String get timeFormat12 => '12-hour';

  @override
  String get settingsAutoLocation => 'Track location automatically';

  @override
  String get settingsAutoLocationHint =>
      'Times update automatically when your city changes.';

  @override
  String get toolsTitle => 'Tools';

  @override
  String get toolsCalendarSection => 'Calendar';

  @override
  String get toolsCalendar => 'Prayer calendar';

  @override
  String get toolsCalendarHint => 'Monthly times and imsakiye';

  @override
  String get toolsDirection => 'Direction';

  @override
  String get toolsTracking => 'Tracking';

  @override
  String get toolsQibla => 'Qibla';

  @override
  String get toolsQiblaHint => 'Find the direction of the Kaaba';

  @override
  String get toolsPrayerTracking => 'Prayer tracking';

  @override
  String get toolsPrayerTrackingHint =>
      'Mark what you prayed, count what you owe';

  @override
  String get toolsDhikr => 'Dhikr counter';

  @override
  String get toolsDhikrHint => 'Counter with a target';

  @override
  String get toolsPrivacyNote =>
      'Qibla, calendar, tracking and dhikr counter work on your device. Sermons come from our server; mosque search opens in your maps app.';

  @override
  String get qiblaTitle => 'Qibla';

  @override
  String get qiblaFromNorth => 'Clockwise from north';

  @override
  String get qiblaNeedsLocation => 'Location required';

  @override
  String get qiblaNeedsLocationHint =>
      'Pick a location or use GPS to find the qibla.';

  @override
  String get qiblaWaiting => 'Waiting for compass…';

  @override
  String get qiblaCalibrate =>
      'The compass needs calibration. Move your phone in a figure eight for a few seconds.';

  @override
  String get qiblaAligned => 'You are facing the qibla';

  @override
  String qiblaTurnRight(Object degrees) {
    return 'Turn $degrees° right';
  }

  @override
  String qiblaTurnLeft(Object degrees) {
    return 'Turn $degrees° left';
  }

  @override
  String get trackingTitle => 'Prayer tracking';

  @override
  String get trackingLastDays => 'Last 7 days';

  @override
  String get trackingQadaCounter => 'Missed prayers';

  @override
  String get trackingDone => 'Prayed';

  @override
  String get trackingQada => 'Missed';

  @override
  String get trackingEmpty => 'Empty';

  @override
  String get dhikrTitle => 'Dhikr counter';

  @override
  String get dhikrTarget => 'Target';

  @override
  String get dhikrTapToCount => 'Tap anywhere to count';

  @override
  String dhikrProgress(Object remaining, Object laps) {
    return '$remaining to go · Round $laps';
  }

  @override
  String dhikrTodayTotal(Object count) {
    return 'Today: $count';
  }

  @override
  String get dhikrResetTitle => 'Reset counter';

  @override
  String get dhikrResetBody => 'Today\'s count will be cleared.';

  @override
  String notificationPrayerNow(Object prayer) {
    return '$prayer time has begun';
  }

  @override
  String notificationPrayerSoon(Object prayer) {
    return '$prayer is approaching';
  }

  @override
  String notificationMinutesLeft(Object prayer, Object minutes) {
    return '$minutes minutes to $prayer';
  }

  @override
  String notificationDerivedSoon(Object name) {
    return '$name is approaching';
  }

  @override
  String notificationDerivedMinutesLeft(Object name, Object minutes) {
    return '$minutes minutes to $name';
  }

  @override
  String religiousDayTodayEstimated(Object name) {
    return '$name is today. The date is calculated and may differ by a day from the official calendar.';
  }

  @override
  String religiousDayToday(Object name) {
    return '$name is today.';
  }

  @override
  String religiousDayTomorrowTitle(Object name) {
    return '$name is tomorrow';
  }

  @override
  String religiousDayTomorrowBody(Object name) {
    return '$name will be observed tomorrow.';
  }

  @override
  String get derivedIshraq => 'Ishraq';

  @override
  String get derivedIstiwa => 'Zawal (disliked time)';

  @override
  String get derivedPreMaghrib => 'Before Maghrib (disliked time)';

  @override
  String get derivedMidnight => 'Islamic midnight';

  @override
  String get derivedLastThird => 'Last third of the night';

  @override
  String get derivedIshraqHint => 'Disliked time ends after sunrise';

  @override
  String get derivedIstiwaHint => 'Disliked time before noon begins';

  @override
  String get derivedPreMaghribHint => 'Disliked time before sunset begins';

  @override
  String get derivedMidnightHint => 'Midpoint of the Islamic night';

  @override
  String get derivedLastThirdHint => 'Tahajjud time begins';

  @override
  String get remindersTitle => 'Reminders';

  @override
  String get remindersNotifications => 'Notifications';

  @override
  String get remindersAlarms => 'Alarms';

  @override
  String get remindersNoNotifications => 'No notifications yet';

  @override
  String get remindersNoNotificationsHint =>
      'Add a notification to be reminded\nat prayer times.';

  @override
  String get remindersNoAlarms => 'No alarms yet';

  @override
  String get remindersNoAlarmsHint =>
      'Add a fixed-time or prayer-anchored alarm';

  @override
  String remindersCount(Object count) {
    return '$count reminders';
  }

  @override
  String remindersAlarmCount(Object count) {
    return '$count alarms';
  }

  @override
  String get remindersAddFriday => 'Add Friday prayer reminder';

  @override
  String get reminderFridayLabel => 'Friday prayer';

  @override
  String get reminderOnTime => 'On time';

  @override
  String reminderMinutesBefore(Object minutes) {
    return '$minutes min before';
  }

  @override
  String get reminderSkippedOnce => 'Skipped just this once';

  @override
  String get reminderOff => 'Off';

  @override
  String get reminderScheduleFailed =>
      'Could not be scheduled — edit and save to retry';

  @override
  String get quietTitle => 'Quiet times';

  @override
  String get quietIntro =>
      'Around the prayer time you choose, adhan notifications arrive silently or not at all. Your alarms are not affected.';

  @override
  String get quietFridaySection => 'Friday prayer';

  @override
  String get quietFridayTitle => 'Silent at Friday prayer';

  @override
  String get quietFridayHint =>
      'Notifications go quiet around Friday noon. You can change the durations or turn it off.';

  @override
  String get quietCustomSection => 'Other prayer times';

  @override
  String get quietNoCustom => 'No other quiet times yet.';

  @override
  String get quietAddWindow => 'Add quiet time';

  @override
  String get quietMinutesBefore => 'Before prayer time';

  @override
  String get quietMinutesAfter => 'After prayer time';

  @override
  String get quietModeLabel => 'Notifications';

  @override
  String get quietModeSilent => 'Silently';

  @override
  String get quietModeSilentHint => 'Notification appears without sound';

  @override
  String get quietModeSkip => 'Not at all';

  @override
  String get quietModeSkipHint => 'The notification is not scheduled at all';

  @override
  String quietWindowSummary(Object before, Object after) {
    return '$before min before – $after min after';
  }

  @override
  String get quietPrayerLabel => 'Prayer';

  @override
  String get prefsNewSound => 'New notification sound';

  @override
  String get soundSystem => 'System sound';

  @override
  String get soundSystemHint => 'Your device\'s default notification sound';

  @override
  String get soundBeep => 'Short chime';

  @override
  String get soundBeepHint => 'The app\'s own short tone';

  @override
  String get soundSilent => 'Silent';

  @override
  String get soundSilentHint => 'Notification appears without sound';

  @override
  String get prefsShowInFocus => 'Show during Focus';

  @override
  String get prefsShowInFocusHint =>
      'Notifications are not held back by Focus. This does not bypass the silent switch.';

  @override
  String get prefsReligiousDays => 'Religious days';

  @override
  String get prefsReligiousDaysHint =>
      'Reminds you at sunset on holy nights and festivals. Dates are computed from the Hijri calendar and may differ by a day from the official one.';

  @override
  String get prefsReligiousDayEve => 'Also remind the day before';

  @override
  String get prefsReligiousDayEveHint =>
      'Sends a \"tomorrow\" notification at noon.';

  @override
  String get alarmAdd => 'Add alarm';

  @override
  String get alarmEdit => 'Edit alarm';

  @override
  String get alarmFixedTime => 'Fixed time';

  @override
  String get alarmAnchored => 'By prayer';

  @override
  String get alarmRepeat => 'Repeat';

  @override
  String get alarmLabel => 'Label';

  @override
  String get alarmLabelHint => 'e.g. Suhoor';

  @override
  String get alarmSound => 'Sound';

  @override
  String get alarmSoundDefault => 'Default';

  @override
  String get alarmSoundCustom => 'Custom sound';

  @override
  String get alarmSoundPick => 'Pick a sound from device…';

  @override
  String get alarmSoundVolumeNote =>
      'Alarms play at the Ringer & Alerts volume.';

  @override
  String get alarmVibrate => 'Vibration';

  @override
  String get alarmFadeIn => 'Fade the sound in';

  @override
  String get alarmFadeInHint =>
      'The alarm starts quiet and reaches full volume in a few seconds.';

  @override
  String get alarmSnooze => 'Snooze';

  @override
  String get alarmSnoozeCount => 'Snooze limit';

  @override
  String get alarmSnoozeUnlimited => 'Unlimited';

  @override
  String alarmSnoozeTimes(Object count) {
    return '$count times';
  }

  @override
  String get alarmMission => 'Dismiss task';

  @override
  String get alarmMissionQuestion => 'How will you dismiss the alarm?';

  @override
  String get missionNone => 'No task';

  @override
  String get missionNoneHint => 'Dismissed by swiping';

  @override
  String get missionMath => 'Math';

  @override
  String get missionMathHint => 'Solve problems to dismiss';

  @override
  String get missionShake => 'Shake';

  @override
  String get missionShakeHint => 'Dismissed by shaking the phone';

  @override
  String get missionQr => 'Scan QR';

  @override
  String get missionQrHint => 'Scan the saved code to dismiss';

  @override
  String get missionLevel => 'Difficulty';

  @override
  String get missionLevelEasy => 'Easy';

  @override
  String get missionLevelMedium => 'Medium';

  @override
  String get missionLevelHard => 'Hard';

  @override
  String get missionLevelExtreme => 'Extreme';

  @override
  String get missionLevelEasyHint => '1 question · addition, subtraction';

  @override
  String get missionLevelMediumHint =>
      '2 questions · two-digit addition, subtraction';

  @override
  String get missionLevelHardHint =>
      '3 questions · two-digit × one-digit multiplication';

  @override
  String get missionLevelExtremeHint =>
      '3 questions · two-digit × two-digit multiplication';

  @override
  String stopMissionSummaryPlain(String mission, int seconds) {
    return '$mission · $seconds s';
  }

  @override
  String get alarmEveryDay => 'Every day';

  @override
  String get alarmWeekdays => 'Weekdays';

  @override
  String get alarmWeekend => 'Weekend';

  @override
  String get alarmRepeatOnce => 'Once';

  @override
  String alarmRepeatOnceHint(String day, String time) {
    return 'Rings once $day at $time, then turns itself off.';
  }

  @override
  String alarmCopySuffix(String label) {
    return '$label (copy)';
  }

  @override
  String get alarmDuplicate => 'Duplicate';

  @override
  String get alarmDeleteAction => 'Delete alarm';

  @override
  String get errorGeneric => 'Something went wrong';

  @override
  String get calendarTitle => 'Prayer Calendar';

  @override
  String get calendarShare => 'Share calendar';

  @override
  String get calendarLoading => 'Loading calendar…';

  @override
  String get calendarShareFailed => 'Could not create the calendar image';

  @override
  String calendarDayCount(Object count) {
    return '$count days';
  }

  @override
  String get calendarPreviousMonth => 'Previous month';

  @override
  String get calendarNextMonth => 'Next month';

  @override
  String get calendarMonthUnavailable =>
      'Prayer times for this month have not been published yet.';

  @override
  String get upcomingNext => 'NEXT';

  @override
  String upcomingNotification(Object prayer) {
    return '$prayer notification';
  }

  @override
  String get upcomingTomorrow => 'tomorrow';

  @override
  String get upcomingToday => 'today';

  @override
  String get snackNotificationAdded => 'Notification added';

  @override
  String get snackNotificationUpdated => 'Notification updated';

  @override
  String get snackNotificationDeleted => 'Notification deleted';

  @override
  String get notificationDeleteAction => 'Delete notification';

  @override
  String get snackNotificationExists => 'This notification already exists';

  @override
  String get snackAlarmDeleted => 'Alarm deleted';

  @override
  String get snackSkipOnce => 'Just this once';

  @override
  String get snackUndo => 'Undo';

  @override
  String get locationAdd => 'Add location';

  @override
  String get locationUseGps => 'Use my location';

  @override
  String shareCaption(Object location, Object period) {
    return '$location · prayer times for $period';
  }

  @override
  String get ramadanIftarCountdown => 'To iftar';

  @override
  String get ramadanSuhoorCountdown => 'To end of suhoor';

  @override
  String ramadanDay(Object day) {
    return 'Ramadan day $day';
  }

  @override
  String get ramadanCalendarTitle => 'Ramadan Timetable';

  @override
  String get ramadanFastingSection => 'Fasting';

  @override
  String get ramadanFasted => 'Fasted';

  @override
  String get ramadanFastMissed => 'To make up';

  @override
  String get ramadanFastExempt => 'Exempt';

  @override
  String get ramadanFastingQada => 'Fasts to make up';

  @override
  String get ramadanSetupTitle => 'Ramadan reminders';

  @override
  String get ramadanSetupBody =>
      'Add suhoor (45 min before Fajr) and iftar notifications? They appear in your reminders list and can be removed anytime.';

  @override
  String get ramadanSetupAccept => 'Add';

  @override
  String get ramadanSuhoorLabel => 'Suhoor';

  @override
  String get ramadanIftarLabel => 'Iftar';

  @override
  String get ramadanRemindersAdded => 'Suhoor and iftar reminders added';

  @override
  String get locationsTitle => 'Locations';

  @override
  String get locationsLoading => 'Loading locations…';

  @override
  String locationsLoadFailed(Object error) {
    return 'Could not load locations: $error';
  }

  @override
  String get locationsEmpty => 'No locations added yet';

  @override
  String get locationsEmptyHint => 'Search your district or use your location';

  @override
  String get locationsLongPressHint =>
      'Touch and hold a row to delete a location that is not active.';

  @override
  String get locationActive => 'ACTIVE';

  @override
  String get locationAddTitle => 'Add location';

  @override
  String get locationEditTitle => 'Edit location';

  @override
  String get locationSearchPlaceholder => 'Search province or district...';

  @override
  String get locationSearchNoResult =>
      'No results.\nCheck the province or district name.';

  @override
  String get locationGettingPosition => 'Getting location…';

  @override
  String get locationPermissionTitle => 'Location permission';

  @override
  String get locationPermissionBody =>
      'Location permission is needed to find your district and show its prayer times. Your location is used only to find the nearest district.';

  @override
  String get locationPermissionAllow => 'Allow';

  @override
  String get locationServicesOff =>
      'Location services are off. Please turn them on.';

  @override
  String get locationPermissionDenied =>
      'Location permission is permanently denied. Grant it from Settings.';

  @override
  String get locationUpdated => 'Location updated';

  @override
  String get locationCustomName => 'Custom name (optional)';

  @override
  String get locationCustomNameHint => 'e.g. Home, Work';

  @override
  String get locationChange => 'Change';

  @override
  String locationUndoFailed(Object error) {
    return 'Could not undo: $error';
  }

  @override
  String get widgetTomorrow => 'Tomorrow';

  @override
  String get widgetStale => 'Out of date';

  @override
  String get widgetOpenApp => 'Open the app for prayer times';

  @override
  String get widgetKerahat => 'Disliked time';

  @override
  String get widgetKerahatSoon => 'Disliked time in';

  @override
  String get widgetUpdateApp => 'Please update the app';

  @override
  String siriAnswer(Object prayer, Object time, Object remaining) {
    return '$prayer at $time, $remaining left.';
  }

  @override
  String durationHourMinute(Object hours, Object minutes) {
    return '$hours h $minutes min';
  }

  @override
  String durationHour(Object hours) {
    return '$hours h';
  }

  @override
  String durationMinute(Object minutes) {
    return '$minutes min';
  }

  @override
  String get hijriMuharram => 'Muharram';

  @override
  String get hijriSafar => 'Safar';

  @override
  String get hijriRabiAwwal => 'Rabi al-Awwal';

  @override
  String get hijriRabiThani => 'Rabi al-Thani';

  @override
  String get hijriJumadaAwwal => 'Jumada al-Awwal';

  @override
  String get hijriJumadaThani => 'Jumada al-Thani';

  @override
  String get hijriRajab => 'Rajab';

  @override
  String get hijriShaban => 'Sha\'ban';

  @override
  String get hijriRamadan => 'Ramadan';

  @override
  String get hijriShawwal => 'Shawwal';

  @override
  String get hijriDhulQadah => 'Dhu al-Qi\'dah';

  @override
  String get hijriDhulHijjah => 'Dhu al-Hijjah';

  @override
  String get religiousNewYear => 'Islamic New Year';

  @override
  String get religiousAshura => 'Ashura';

  @override
  String get religiousMawlid => 'Mawlid al-Nabi';

  @override
  String get religiousRegaib => 'Laylat al-Raghaib';

  @override
  String get religiousMiraj => 'Laylat al-Miraj';

  @override
  String get religiousBaraat => 'Laylat al-Baraat';

  @override
  String get religiousRamadanStart => 'Start of Ramadan';

  @override
  String get religiousQadr => 'Laylat al-Qadr';

  @override
  String get religiousEidFitr => 'Eid al-Fitr';

  @override
  String get religiousArafah => 'Day of Arafah';

  @override
  String get religiousEidAdha => 'Eid al-Adha';

  @override
  String get calcTuneHint =>
      'Shift times by a few minutes to match your calendar. Notifications, alarms and the widget use the adjusted times.';

  @override
  String minutesShort(Object minutes) {
    return '$minutes min';
  }

  @override
  String get offlineFresh => 'Data is up to date';

  @override
  String get offlineShouldUpdate => 'Data should be refreshed';

  @override
  String get offlineTooOld => 'Data is too old, an update is needed';

  @override
  String get offlineNoData => 'No data';

  @override
  String get offlineNoConnection =>
      'No internet connection. Showing saved data.';

  @override
  String get offlineFetchFailed =>
      'Could not fetch data. Please check your connection.';

  @override
  String get offlineUpdateFailed => 'Update failed. Showing saved data.';

  @override
  String errorDataLoad(Object error) {
    return 'Error loading data: $error';
  }

  @override
  String errorLocationChange(Object error) {
    return 'Could not change location: $error';
  }

  @override
  String errorGpsRefresh(Object error) {
    return 'GPS refresh failed: $error';
  }

  @override
  String gpsUpdated(Object location) {
    return 'GPS location updated: $location';
  }

  @override
  String get errorParseFormat =>
      'The data format may have changed. Please try updating the app.';

  @override
  String get loading => 'Loading…';

  @override
  String get today => 'TODAY';

  @override
  String get nextLabel => 'NEXT';

  @override
  String get alarmQrRequired => 'Scan or type a code for the QR task';

  @override
  String get alarmPickSavedCode => 'Pick a saved code';

  @override
  String get alarmAnchorQuestion => 'Anchored to which prayer?';

  @override
  String get alarmBefore => 'Before';

  @override
  String get alarmAfter => 'After';

  @override
  String get alarmBeforePrayer => 'Before the prayer';

  @override
  String get alarmAfterPrayer => 'After the prayer';

  @override
  String get alarmSoundImportFailed => 'Could not import the sound file';

  @override
  String get alarmSnoozeMinutes => 'Snooze duration';

  @override
  String get qrSaveTitle => 'Save code to library';

  @override
  String get qrSaveHint => 'e.g. Bathroom mirror';

  @override
  String get qrLibraryEmpty =>
      'No saved codes yet — save a code after scanning';

  @override
  String get qrRenameTitle => 'Rename code';

  @override
  String get qrInUseTitle => 'Code in use';

  @override
  String qrInUseBody(Object alarms) {
    return 'These alarms use this code as their task: $alarms. Deleting it from the library does not break the alarm, but you cannot pick the code again.';
  }

  @override
  String get qrDeleteAnyway => 'Delete anyway';

  @override
  String get qrDefaultName => 'QR code';

  @override
  String get qrFieldHint => 'Scan or type the code';

  @override
  String get qrScanTooltip => 'Scan code';

  @override
  String get qrFieldNote =>
      'Stick the code away from your bed — bathroom door, kitchen. The alarm only stops when this code is scanned.';

  @override
  String get stopJustNow => 'just now';

  @override
  String stopMinutesAgo(Object minutes) {
    return '$minutes min ago';
  }

  @override
  String stopSnoozeLeft(Object count) {
    return '$count left';
  }

  @override
  String get stopDoMission => 'Do the task';

  @override
  String stopReturnsIn(Object countdown) {
    return 'The alarm returns in $countdown if you do not choose';
  }

  @override
  String stopClosesIn(Object countdown) {
    return 'Closes in $countdown if untouched';
  }

  @override
  String get missionTimeUp => 'Time is up, the alarm is returning';

  @override
  String get missionCountdownNote => 'the alarm returns when time runs out';

  @override
  String get missionCloseCompletely => 'Dismiss the alarm completely';

  @override
  String get missionWrongAnswer => 'Wrong, try again.';

  @override
  String get missionShakeDone => 'done';

  @override
  String get qrMissionNoCode => 'This alarm has no saved QR code.';

  @override
  String get qrMissionNoCodeHint =>
      'Edit the alarm to add a code, or use the emergency exit.';

  @override
  String get qrMissionMismatch => 'A different code was scanned';

  @override
  String get qrMissionScanSaved => 'Scan the code you saved';

  @override
  String get qrMissionFindCode =>
      'Find the code you saved when setting the alarm and scan it.';

  @override
  String get qrMissionAimCamera => 'Point the camera at the code.';

  @override
  String get abortDismissing => 'i am dismissing the alarm';

  @override
  String get abortDismissingHard =>
      'i am dismissing the alarm without the task';

  @override
  String get abortTitle => 'You are dismissing the alarm without the task.';

  @override
  String get abortMaxLevel =>
      'The exit is already at its hardest level; it will not get harder.';

  @override
  String get abortHarderNext => 'Next time the exit will be harder.';

  @override
  String abortTypePhrase(Object phrase) {
    return 'Type this exactly: “$phrase”';
  }

  @override
  String get abortPhraseHint => 'Type the phrase';

  @override
  String get abortHoldToClose => 'Hold for 3 seconds to dismiss';

  @override
  String get remindersAddButton => 'Add notification';

  @override
  String get remindersTimeSection => 'Notification time';

  @override
  String get remindersNew => 'New notification';

  @override
  String get remindersEdit => 'Edit notification';

  @override
  String get remindersWhen => 'When?';

  @override
  String get remindersPrayerGroup => 'Prayer times';

  @override
  String get remindersDerivedGroup => 'Calculated times';

  @override
  String get remindersDerivedExplain =>
      'These are not adhan times; they are calculated from sunrise, Dhuhr and Maghrib.';

  @override
  String get remindersFormulaIshraq => '45 min after sunrise';

  @override
  String get remindersFormulaIstiwa => '10 min before Dhuhr';

  @override
  String get remindersFormulaPreMaghrib => '45 min before Maghrib';

  @override
  String get remindersFormulaMidnight =>
      'Midpoint between Maghrib and the next Fajr';

  @override
  String get remindersFormulaLastThird =>
      'Start of the last third of the night between Maghrib and the next Fajr';

  @override
  String remindersTodayAt(String time) {
    return 'Today $time';
  }

  @override
  String remindersNextPreview(String day, String time) {
    return 'Next: $day $time';
  }

  @override
  String get remindersDaysSection => 'Days';

  @override
  String get remindersLabelSection => 'Label (optional)';

  @override
  String get remindersOnTimeOption => 'On time';

  @override
  String get remindersBeforeOption => 'Before';

  @override
  String get remindersPickMinutes => 'Pick minutes';

  @override
  String get remindersMinOffsetError => 'Must be at least 1 min before';

  @override
  String remindersMaxOffsetError(String max) {
    return 'You can add a notification at most $max before this prayer.';
  }

  @override
  String get remindersLongPressHint => 'Touch and hold a row to delete it.';

  @override
  String get remindersIntro =>
      'For each prayer you can be reminded on time or X minutes before.';

  @override
  String get alarmsLongPressHint =>
      'Touch and hold a row to duplicate or delete it. Use \"Undo\" to restore a deleted alarm.';

  @override
  String get alarmsRescheduleNote =>
      'Alarms are rescheduled as prayer data updates.';

  @override
  String get alarmsUnsupported =>
      'Audible alarms need iOS 26.1 or later. Your alarms will be here once you update.';

  @override
  String alarmsUnsupportedKept(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saved alarms are kept.',
      one: '1 saved alarm is kept.',
    );
    return '$_temp0';
  }

  @override
  String get alarmsNeedPermission => 'Permission is needed for alarms to ring.';

  @override
  String get permissionGrant => 'Grant';

  @override
  String get notificationsNeedPermission =>
      'You need to grant permission to receive notifications.';

  @override
  String get exactAlarmOff =>
      'Exact alarms are off. Notifications may be delayed.';

  @override
  String get actionOpen => 'Open';

  @override
  String alarmDeleted(Object label) {
    return 'Alarm $label deleted';
  }

  @override
  String get alarmTurnedOff => 'Alarm turned off';

  @override
  String snoozeUntil(Object time) {
    return 'Rings at $time';
  }

  @override
  String get themeDark => 'Dark';

  @override
  String get themeLight => 'Light';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLabel => 'Theme';

  @override
  String get appearanceTimeColor => 'Color follows the time';

  @override
  String get appearanceTimeColorOn => 'The background shifts through the day';

  @override
  String get appearanceTimeColorOff => 'Pick a fixed palette';

  @override
  String get settingsVersionLoading => 'Loading version…';

  @override
  String settingsVersion(Object version) {
    return 'Version $version';
  }

  @override
  String get settingsFooter =>
      'Times are stored on your device; only district search and location resolution reach the server.';

  @override
  String get privacyBody =>
      'Your location and saved districts stay on your device. Search text and an approximate coordinate (~100 m) for location resolution are sent only to our own prayer-time server; it does not store them or link them to you. Prayer times come from the Presidency of Religious Affairs (Diyanet). For nearby mosques, the coordinate is passed only to the maps app you open.';

  @override
  String get privacyFullPolicy => 'Read full policy';

  @override
  String dstSummer(Object offset) {
    return 'Daylight saving time in effect ($offset)';
  }

  @override
  String dstWinter(Object offset) {
    return 'Standard time in effect ($offset)';
  }

  @override
  String get weekdayShortMon => 'Mon';

  @override
  String get weekdayShortTue => 'Tue';

  @override
  String get weekdayShortWed => 'Wed';

  @override
  String get weekdayShortThu => 'Thu';

  @override
  String get weekdayShortFri => 'Fri';

  @override
  String get weekdayShortSat => 'Sat';

  @override
  String get weekdayShortSun => 'Sun';

  @override
  String get weekdayLetterMon => 'Mo';

  @override
  String get weekdayLetterTue => 'Tu';

  @override
  String get weekdayLetterWed => 'We';

  @override
  String get weekdayLetterThu => 'Th';

  @override
  String get weekdayLetterFri => 'Fr';

  @override
  String get weekdayLetterSat => 'Sa';

  @override
  String get weekdayLetterSun => 'Su';

  @override
  String offsetMinutes(Object sign, Object minutes) {
    return '$sign$minutes min';
  }

  @override
  String snoozeRingsAt(Object time) {
    return 'Rings at $time';
  }

  @override
  String get snoozeBadgeLabel => 'SNOOZED';

  @override
  String snoozeBadgeSemantics(Object time) {
    return 'Snoozed, rings at $time, tap for options';
  }

  @override
  String errorGenericWith(Object error) {
    return 'Error: $error';
  }

  @override
  String locationDeleted(Object location) {
    return '$location deleted';
  }

  @override
  String get locationDeleteAction => 'Delete location';

  @override
  String get androidChannelName => 'Prayer Times notifications';

  @override
  String get androidChannelDescription => 'Notifications for prayer times';

  @override
  String missionSnoozeAction(int minutes, int count) {
    return 'Snooze $minutes min · $count left';
  }

  @override
  String get appName => 'Prayer Times & Alarm';

  @override
  String get alarmAnchorLabel => 'Prayer';

  @override
  String offsetRangeHint(int max) {
    return '1 - $max min';
  }

  @override
  String stopSnoozeAction(int minutes) {
    return 'Snooze · $minutes min';
  }

  @override
  String get actionBack => 'Back';

  @override
  String get locationAutoDetect => 'Detect my location automatically';

  @override
  String locationsCount(int count) {
    return '$count locations';
  }

  @override
  String get countdownLessThanMinute => '<1m';

  @override
  String countdownMinutesShort(int minutes) {
    return '${minutes}m';
  }

  @override
  String countdownHourMinuteShort(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get missionShakeRemaining => 'more shakes to go';

  @override
  String get alarmFixedSection => 'Time';

  @override
  String get alarmTimingSection => 'Timing';

  @override
  String get alarmExactTime => 'On time';

  @override
  String alarmSnoozeMinutesOption(int minutes) {
    return '$minutes minutes';
  }

  @override
  String get alarmDefaultLabel => 'Alarm';

  @override
  String get soundFileTypeLabel => 'Audio';

  @override
  String get stopHeadline => 'ALARM STOPPED';

  @override
  String get stopSnoozedHeadline => 'ALARM SNOOZED';

  @override
  String stopRingsAt(String time) {
    return 'Rings at $time';
  }

  @override
  String stopSnoozedCount(Object count) {
    return 'Snoozed ×$count';
  }

  @override
  String get stopCloseAlarm => 'Turn off alarm';

  @override
  String stopNextPrayer(String prayer, String time, String remaining) {
    return 'Next $prayer · $time · $remaining';
  }

  @override
  String stopMissionSummary(String mission, String level, int seconds) {
    return '$mission · $level · $seconds s';
  }

  @override
  String get missionAnswerHint => 'Answer';

  @override
  String get missionFinish => 'Finish';

  @override
  String get missionConfirm => 'Confirm';

  @override
  String missionAbortWait(int seconds) {
    return 'Wait: $seconds s';
  }

  @override
  String get qrScannerTitle => 'Scan the code';

  @override
  String get qrTorchOn => 'Turn on the flash';

  @override
  String get qrTorchOff => 'Turn off the flash';

  @override
  String get qrSectionLabel => 'QR CODE';

  @override
  String get locationTypeGps => 'GPS location';

  @override
  String get locationTypeManual => 'Manual';

  @override
  String locationSaveFailed(String error) {
    return 'Could not save: $error';
  }

  @override
  String get versionUnknown => 'Unknown';

  @override
  String get errorLocationPermission => 'Location permission is required';

  @override
  String reminderMinutesAfter(int minutes) {
    return '$minutes min after';
  }

  @override
  String get reminderTimeUnavailable =>
      'Prayer times are needed to calculate the next alarm';

  @override
  String get reminderSort => 'Sort';

  @override
  String get reminderSortCustom => 'Custom order';

  @override
  String get reminderSortNextFire => 'Next scheduled time';

  @override
  String get reminderSortName => 'Name';

  @override
  String get reminderReorder => 'Edit order';

  @override
  String get reminderReorderDone => 'Finish ordering';

  @override
  String get reminderReorderHint => 'Drag the handle to change the order.';

  @override
  String get reminderOrderSaveFailed => 'Could not save the order. Try again.';

  @override
  String get reminderOrderLoadFailed =>
      'Could not load your saved order. Reopen this screen.';

  @override
  String durationHoursShort(int hours) {
    return '$hours h';
  }

  @override
  String durationDaysShort(int days) {
    return '$days d';
  }

  @override
  String reminderBeforeDuration(String duration) {
    return '$duration before';
  }

  @override
  String reminderAfterDuration(String duration) {
    return '$duration after';
  }

  @override
  String quietWindowDurationSummary(String before, String after) {
    return '$before before – $after after';
  }

  @override
  String get quietWindowDeleteAction => 'Delete quiet time';

  @override
  String get quietWindowDeleted => 'Quiet time deleted';

  @override
  String durationAgo(String duration) {
    return '$duration ago';
  }

  @override
  String notificationDurationLeft(String name, String duration) {
    return '$duration until $name';
  }

  @override
  String get kerahatBandLabel => 'Disliked time';

  @override
  String get kerahatSoonBandLabel => 'Disliked time in';

  @override
  String get kerahatAfterSunrise => 'After sunrise';

  @override
  String get kerahatBeforeDhuhr => 'Before Dhuhr';

  @override
  String get kerahatBeforeMaghrib => 'Before sunset';

  @override
  String kerahatTimeRange(String start, String end) {
    return '$start–$end';
  }

  @override
  String get kerahatSheetTitle => 'Disliked prayer times';

  @override
  String get kerahatApproximation =>
      'For temperate regions, these intervals are calculated as approximately 45/10/45 minutes.';

  @override
  String get kerahatExceptions =>
      'Rulings may differ by prayer type and school of law. The obligatory Asr prayer of that day may be performed while the sun is setting.';

  @override
  String get kerahatSourceName =>
      'Source: Diyanet High Council of Religious Affairs';

  @override
  String get alarmChangeFailed =>
      'The alarm change could not be completed. Try again.';

  @override
  String get alarmCancellationPending =>
      'The alarm could not be removed from the device';

  @override
  String get settingsPrayerTune => 'Time adjustment';

  @override
  String get dataSourceDiyanet => 'Presidency of Religious Affairs (Diyanet)';

  @override
  String placeAliasIncluded(String alias) {
    return '$alias is included';
  }

  @override
  String get locationNeedsInternet =>
      'Adding a location needs an internet connection.';

  @override
  String get locationNoCoverage =>
      'This area isn\'t supported yet; search and pick your district.';

  @override
  String locationGpsConfirm(String place) {
    return 'Times will be shown for $place';
  }

  @override
  String get actionConfirm => 'Confirm';

  @override
  String get locationEditChangeDistrict => 'Change district';

  @override
  String get migrationTitle => 'Verify your locations';

  @override
  String get migrationIntro =>
      'Prayer times now come from Diyanet\'s district tables. Pick the right district for the saved locations below.';

  @override
  String get migrationAmbiguousHint =>
      'More than one match; pick the right district.';

  @override
  String get migrationUnsupported => 'This location is no longer supported.';

  @override
  String get migrationSearchOther => 'Search another district';

  @override
  String get migrationActiveCannotDelete =>
      'The active location can\'t be deleted; pick a district.';

  @override
  String get locationNeedsVerification =>
      'This location needs its district verified. Connect to the internet and try again.';

  @override
  String get actionSelect => 'Select';

  @override
  String get osmDistrictAttribution =>
      'District coordinates © OpenStreetMap contributors';

  @override
  String get dailyVerseTitle => 'Verse of the Day';

  @override
  String get dailyHadithTitle => 'Hadith of the Day';

  @override
  String get dailyPrayerTitle => 'Prayer of the Day';

  @override
  String get dailyContentCopied => 'Copied';

  @override
  String get toolsMosques => 'Nearby mosques';

  @override
  String get toolsMosquesHint => 'Search in your maps app';

  @override
  String get mosqueSearchQuery => 'mosque';

  @override
  String mosquesByPrayerLocation(String place) {
    return 'Around my prayer-time location ($place)';
  }

  @override
  String get mosquesByCurrentLocation => 'Around where I am now';

  @override
  String get mosquesLocationFailed =>
      'Couldn\'t get your location. Search around your prayer-time location instead?';

  @override
  String get mosquesSearchAction => 'Search';

  @override
  String get mosquesPermissionBody =>
      'To search for mosques around you, your location is read once. It is passed only to the maps app you open.';

  @override
  String get mosquesOpenFailed => 'Couldn\'t open the maps app';

  @override
  String get mapAppPickerTitle => 'Maps app';

  @override
  String get settingsMapApp => 'Maps app for nearby mosques';

  @override
  String get mapAppApple => 'Apple Maps';

  @override
  String get mapAppGoogle => 'Google Maps';

  @override
  String get mapAppYandex => 'Yandex Maps';

  @override
  String get mapAppAsk => 'Ask each time';

  @override
  String get toolsReadingSection => 'Reading';

  @override
  String get toolsSermons => 'Sermons';

  @override
  String get toolsSermonsHint => 'Weekly sermon by Diyanet';

  @override
  String get sermonsTitle => 'Sermons';

  @override
  String get sermonKindFriday => 'Friday';

  @override
  String get sermonKindEid => 'Eid';

  @override
  String get sermonThisWeek => 'This week\'s sermon';

  @override
  String get sermonEid => 'Eid sermon';

  @override
  String get sermonRead => 'Read';

  @override
  String get sermonSource => 'Source: Diyanet Haber';

  @override
  String get sermonFootnotes => 'Notes';

  @override
  String get sermonTextSmaller => 'Smaller text';

  @override
  String get sermonTextLarger => 'Larger text';

  @override
  String get sermonOpenFailed => 'Couldn\'t open the page';

  @override
  String get sermonsEmpty => 'No sermons yet';

  @override
  String get sermonsLoadFailed =>
      'Couldn\'t load sermons. Check your internet connection.';

  @override
  String get androidChannelBeepName => 'Ezan Vakti notifications (short tone)';

  @override
  String get androidChannelSilentName => 'Ezan Vakti notifications (silent)';

  @override
  String get quietSilencePhone => 'Silence the phone too';

  @override
  String get quietSilencePhoneHint =>
      'Do Not Disturb turns on and goes off when the quiet time ends';

  @override
  String get quietSilencePhoneNoAccess =>
      'Do Not Disturb access is off. Tap to allow.';

  @override
  String get quietSilencePhoneSuffix => 'Phone silenced';

  @override
  String get quietOff => 'Off';

  @override
  String quietTimeRange(String start, String end) {
    return '$start – $end';
  }

  @override
  String quietFridayRange(String range) {
    return 'Friday $range';
  }

  @override
  String get quietFridayModeSilent => 'Notifications arrive silently';

  @override
  String get quietFridayModeSkip => 'No notifications';

  @override
  String quietEveryDayTitle(String prayer) {
    return '$prayer · every day';
  }

  @override
  String get quietRowModeSilent => 'Notification arrives silently';

  @override
  String get quietRowModeSkip => 'No notification';

  @override
  String quietPanelTitle(String prayer) {
    return 'Around $prayer';
  }

  @override
  String get quietFridayPanelTitle => 'Around Friday noon prayer';

  @override
  String quietTimelinePrayer(String prayer, String time) {
    return '$prayer $time';
  }

  @override
  String get quietAddConfirm => 'Add';

  @override
  String get alarmUsePhoneVolume => 'Phone\'s alarm volume';

  @override
  String get alarmVolume => 'Volume';

  @override
  String alarmVolumeValue(int percent) {
    return '$percent%';
  }

  @override
  String get alarmVolumeHint =>
      'Volume buttons don\'t change the volume while the alarm rings.';

  @override
  String get prefsAlarmRingLimit => 'Silence alarm after';

  @override
  String get prefsAlarmRingLimitHint =>
      'An alarm that isn\'t dismissed snoozes after this time; with no snoozes left it stops.';

  @override
  String get ringLimitUnlimited => 'Never';

  @override
  String get fullScreenAlarmOff =>
      'Full-screen alarm permission is off. Alarms won\'t open on the lock screen, only as a notification.';

  @override
  String get batteryOptimizationWarning =>
      'This phone may put the app to sleep and delay alarms. Exclude Ezan Vakti from battery optimization.';

  @override
  String get nextPrayerBatteryWarning =>
      'This phone may update the notification late. Exclude Ezan Vakti from battery optimization.';

  @override
  String get actionDontShowAgain => 'Don\'t show again';

  @override
  String get qiblaCompassUnavailable =>
      'This phone has no compass. Use the angle above, measured from north.';

  @override
  String get prefsNextPrayerNotification =>
      'Next prayer in the notification bar';

  @override
  String get prefsNextPrayerNotificationHint =>
      'The next prayer and countdown stay visible, also on the lock screen.';

  @override
  String get permissionSetupTitle => 'Permissions';

  @override
  String get permissionSetupBody => 'So your reminders arrive on time.';

  @override
  String get permissionNotificationsHint => 'Prayer time reminders';

  @override
  String get permissionAlarmsHint => 'Rings on silent and on the lock screen';

  @override
  String get permissionAutostart => 'Autostart';

  @override
  String get permissionAutostartHint =>
      'Turn on Prayer Times & Alarm in the list';

  @override
  String get permissionBattery => 'Battery restriction';

  @override
  String get permissionBatteryHint =>
      'Find Prayer Times & Alarm in the list and remove the restriction';

  @override
  String get permissionOpenSetting => 'Open setting';

  @override
  String get permissionDone => 'Done';

  @override
  String get actionContinue => 'Continue';

  @override
  String get cameraPermissionOff => 'Camera permission is off';

  @override
  String get cameraPermissionOffHint => 'Allow camera access to scan the code.';

  @override
  String get cameraPermissionAlarmWarning =>
      'Camera permission is off. The code can\'t be scanned when a QR alarm rings.';
}
