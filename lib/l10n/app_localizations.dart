import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_zh.dart';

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
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ja'),
    Locale('zh')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Flow'**
  String get appTitle;

  /// No description provided for @appSubtitle.
  ///
  /// In en, this message translates to:
  /// **'FocusFlow'**
  String get appSubtitle;

  /// No description provided for @appTagline.
  ///
  /// In en, this message translates to:
  /// **'Pomodoro · Habit · Mood'**
  String get appTagline;

  /// No description provided for @tabToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get tabToday;

  /// No description provided for @tabFocus.
  ///
  /// In en, this message translates to:
  /// **'Focus'**
  String get tabFocus;

  /// No description provided for @tabHabits.
  ///
  /// In en, this message translates to:
  /// **'Habits'**
  String get tabHabits;

  /// No description provided for @tabStats.
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get tabStats;

  /// No description provided for @tabProfile.
  ///
  /// In en, this message translates to:
  /// **'Me'**
  String get tabProfile;

  /// No description provided for @greetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get greetingMorning;

  /// No description provided for @greetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get greetingAfternoon;

  /// No description provided for @greetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get greetingEvening;

  /// No description provided for @visitor.
  ///
  /// In en, this message translates to:
  /// **'Visitor'**
  String get visitor;

  /// No description provided for @todayFocus.
  ///
  /// In en, this message translates to:
  /// **'Focus today'**
  String get todayFocus;

  /// No description provided for @todayHabit.
  ///
  /// In en, this message translates to:
  /// **'Habits done'**
  String get todayHabit;

  /// No description provided for @startFocus.
  ///
  /// In en, this message translates to:
  /// **'Start focus'**
  String get startFocus;

  /// No description provided for @goHabits.
  ///
  /// In en, this message translates to:
  /// **'My habits'**
  String get goHabits;

  /// No description provided for @tipTitle.
  ///
  /// In en, this message translates to:
  /// **'Tip'**
  String get tipTitle;

  /// No description provided for @tipBody.
  ///
  /// In en, this message translates to:
  /// **'After a pomodoro, take a 5-minute break to let your brain rest.'**
  String get tipBody;

  /// No description provided for @todayProgress.
  ///
  /// In en, this message translates to:
  /// **'Today progress'**
  String get todayProgress;

  /// No description provided for @minutesUnit.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get minutesUnit;

  /// No description provided for @focusFocus.
  ///
  /// In en, this message translates to:
  /// **'Focus'**
  String get focusFocus;

  /// No description provided for @focusBreak.
  ///
  /// In en, this message translates to:
  /// **'Break'**
  String get focusBreak;

  /// No description provided for @focusStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get focusStart;

  /// No description provided for @focusPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get focusPause;

  /// No description provided for @focusResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get focusResume;

  /// No description provided for @focusReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get focusReset;

  /// No description provided for @focusDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get focusDone;

  /// No description provided for @habitsTitle.
  ///
  /// In en, this message translates to:
  /// **'Habits'**
  String get habitsTitle;

  /// No description provided for @habitsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No habits yet. Tap the + button to add one.'**
  String get habitsEmpty;

  /// No description provided for @habitsNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get habitsNew;

  /// No description provided for @habitsWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get habitsWeek;

  /// No description provided for @habitsTarget.
  ///
  /// In en, this message translates to:
  /// **'Goal'**
  String get habitsTarget;

  /// No description provided for @habitsDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get habitsDone;

  /// No description provided for @habitsLongPressHint.
  ///
  /// In en, this message translates to:
  /// **'Long press a habit to edit or delete'**
  String get habitsLongPressHint;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @deleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'This cannot be undone. Delete anyway?'**
  String get deleteConfirm;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @habitEditNew.
  ///
  /// In en, this message translates to:
  /// **'New habit'**
  String get habitEditNew;

  /// No description provided for @habitEditExisting.
  ///
  /// In en, this message translates to:
  /// **'Edit habit'**
  String get habitEditExisting;

  /// No description provided for @habitName.
  ///
  /// In en, this message translates to:
  /// **'Habit name *'**
  String get habitName;

  /// No description provided for @habitNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Read 30 min every day'**
  String get habitNameHint;

  /// No description provided for @habitNameEmpty.
  ///
  /// In en, this message translates to:
  /// **'Please enter a name'**
  String get habitNameEmpty;

  /// No description provided for @habitNameTooLong.
  ///
  /// In en, this message translates to:
  /// **'Name must be 20 chars or less'**
  String get habitNameTooLong;

  /// No description provided for @habitTarget.
  ///
  /// In en, this message translates to:
  /// **'Weekly goal *'**
  String get habitTarget;

  /// No description provided for @habitTargetHint.
  ///
  /// In en, this message translates to:
  /// **'1 ~ 7'**
  String get habitTargetHint;

  /// No description provided for @habitTargetEmpty.
  ///
  /// In en, this message translates to:
  /// **'Please enter a weekly goal'**
  String get habitTargetEmpty;

  /// No description provided for @habitTargetInvalid.
  ///
  /// In en, this message translates to:
  /// **'Please enter an integer 1 ~ 7'**
  String get habitTargetInvalid;

  /// No description provided for @habitIcon.
  ///
  /// In en, this message translates to:
  /// **'Choose icon'**
  String get habitIcon;

  /// No description provided for @habitColor.
  ///
  /// In en, this message translates to:
  /// **'Choose color'**
  String get habitColor;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @saveEdit.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveEdit;

  /// No description provided for @saveHabit.
  ///
  /// In en, this message translates to:
  /// **'Save habit'**
  String get saveHabit;

  /// No description provided for @statsTitle.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get statsTitle;

  /// No description provided for @statsWeekFocus.
  ///
  /// In en, this message translates to:
  /// **'Weekly focus time'**
  String get statsWeekFocus;

  /// No description provided for @statsCompletionRate.
  ///
  /// In en, this message translates to:
  /// **'Habit completion rate'**
  String get statsCompletionRate;

  /// No description provided for @statsLongestStreak.
  ///
  /// In en, this message translates to:
  /// **'Longest streak'**
  String get statsLongestStreak;

  /// No description provided for @statsTodayHabit.
  ///
  /// In en, this message translates to:
  /// **'Today habits'**
  String get statsTodayHabit;

  /// No description provided for @statsSource.
  ///
  /// In en, this message translates to:
  /// **'Stats come from local database ({min} min this week total).'**
  String statsSource(Object min);

  /// No description provided for @statsLoadError.
  ///
  /// In en, this message translates to:
  /// **'Failed to load'**
  String get statsLoadError;

  /// No description provided for @mon.
  ///
  /// In en, this message translates to:
  /// **'M'**
  String get mon;

  /// No description provided for @tue.
  ///
  /// In en, this message translates to:
  /// **'T'**
  String get tue;

  /// No description provided for @wed.
  ///
  /// In en, this message translates to:
  /// **'W'**
  String get wed;

  /// No description provided for @thu.
  ///
  /// In en, this message translates to:
  /// **'T'**
  String get thu;

  /// No description provided for @fri.
  ///
  /// In en, this message translates to:
  /// **'F'**
  String get fri;

  /// No description provided for @sat.
  ///
  /// In en, this message translates to:
  /// **'S'**
  String get sat;

  /// No description provided for @sun.
  ///
  /// In en, this message translates to:
  /// **'S'**
  String get sun;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Me'**
  String get profileTitle;

  /// No description provided for @notLoggedIn.
  ///
  /// In en, this message translates to:
  /// **'Not logged in'**
  String get notLoggedIn;

  /// No description provided for @profileLaunchCount.
  ///
  /// In en, this message translates to:
  /// **'FocusFlow v1.0.0 · launched {count} times'**
  String profileLaunchCount(Object count);

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark mode'**
  String get darkMode;

  /// No description provided for @workMinutes.
  ///
  /// In en, this message translates to:
  /// **'Work duration'**
  String get workMinutes;

  /// No description provided for @breakMinutes.
  ///
  /// In en, this message translates to:
  /// **'Break duration'**
  String get breakMinutes;

  /// No description provided for @workMinutesUnit.
  ///
  /// In en, this message translates to:
  /// **'{min} min'**
  String workMinutesUnit(Object min);

  /// No description provided for @privatePin.
  ///
  /// In en, this message translates to:
  /// **'Mood passcode'**
  String get privatePin;

  /// No description provided for @pinSet.
  ///
  /// In en, this message translates to:
  /// **'Set'**
  String get pinSet;

  /// No description provided for @pinNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get pinNotSet;

  /// No description provided for @exportData.
  ///
  /// In en, this message translates to:
  /// **'Export data (JSON)'**
  String get exportData;

  /// No description provided for @errorLog.
  ///
  /// In en, this message translates to:
  /// **'Error log'**
  String get errorLog;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logout;

  /// No description provided for @logoutConfirm.
  ///
  /// In en, this message translates to:
  /// **'Your nickname will be cleared. Habits and sessions stay.'**
  String get logoutConfirm;

  /// No description provided for @logoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Log out?'**
  String get logoutTitle;

  /// No description provided for @simulateError.
  ///
  /// In en, this message translates to:
  /// **'Simulate error'**
  String get simulateError;

  /// No description provided for @noError.
  ///
  /// In en, this message translates to:
  /// **'No errors yet 🎉'**
  String get noError;

  /// No description provided for @errorCount.
  ///
  /// In en, this message translates to:
  /// **'No errors'**
  String get errorCount;

  /// No description provided for @editWorkMinutes.
  ///
  /// In en, this message translates to:
  /// **'Work duration (min)'**
  String get editWorkMinutes;

  /// No description provided for @editBreakMinutes.
  ///
  /// In en, this message translates to:
  /// **'Break duration (min)'**
  String get editBreakMinutes;

  /// No description provided for @clearPin.
  ///
  /// In en, this message translates to:
  /// **'Clear mood passcode?'**
  String get clearPin;

  /// No description provided for @clearPinBody.
  ///
  /// In en, this message translates to:
  /// **'Private moods will no longer be protected.'**
  String get clearPinBody;

  /// No description provided for @setPin.
  ///
  /// In en, this message translates to:
  /// **'Set mood passcode'**
  String get setPin;

  /// No description provided for @pinHint.
  ///
  /// In en, this message translates to:
  /// **'4~6 digits'**
  String get pinHint;

  /// No description provided for @pinClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get pinClear;

  /// No description provided for @exporting.
  ///
  /// In en, this message translates to:
  /// **'Exporting...'**
  String get exporting;

  /// No description provided for @exportSuccess.
  ///
  /// In en, this message translates to:
  /// **'Exported to: {path}'**
  String exportSuccess(Object path);

  /// No description provided for @exportFail.
  ///
  /// In en, this message translates to:
  /// **'Export failed'**
  String get exportFail;

  /// No description provided for @welcomeLoginTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get welcomeLoginTitle;

  /// No description provided for @welcomeRegisterTitle.
  ///
  /// In en, this message translates to:
  /// **'Join us'**
  String get welcomeRegisterTitle;

  /// No description provided for @welcomeLoginSub.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue your focus journey'**
  String get welcomeLoginSub;

  /// No description provided for @welcomeRegisterSub.
  ///
  /// In en, this message translates to:
  /// **'Create an account to keep your data safe'**
  String get welcomeRegisterSub;

  /// No description provided for @loginRegister.
  ///
  /// In en, this message translates to:
  /// **'Sign in / Sign up'**
  String get loginRegister;

  /// No description provided for @later.
  ///
  /// In en, this message translates to:
  /// **'Maybe later, just browsing'**
  String get later;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get login;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get register;

  /// No description provided for @registerAndLogin.
  ///
  /// In en, this message translates to:
  /// **'Sign up & sign in'**
  String get registerAndLogin;

  /// No description provided for @nickname.
  ///
  /// In en, this message translates to:
  /// **'Nickname *'**
  String get nickname;

  /// No description provided for @nicknameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Alex'**
  String get nicknameHint;

  /// No description provided for @nicknameEmpty.
  ///
  /// In en, this message translates to:
  /// **'Please enter a nickname'**
  String get nicknameEmpty;

  /// No description provided for @nicknameTooLong.
  ///
  /// In en, this message translates to:
  /// **'Nickname must be 12 chars or less'**
  String get nicknameTooLong;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password *'**
  String get password;

  /// No description provided for @passwordHint.
  ///
  /// In en, this message translates to:
  /// **'At least 6 characters'**
  String get passwordHint;

  /// No description provided for @passwordEmpty.
  ///
  /// In en, this message translates to:
  /// **'Please enter a password'**
  String get passwordEmpty;

  /// No description provided for @passwordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 chars'**
  String get passwordTooShort;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password *'**
  String get confirmPassword;

  /// No description provided for @confirmPasswordEmpty.
  ///
  /// In en, this message translates to:
  /// **'Please enter the password again'**
  String get confirmPasswordEmpty;

  /// No description provided for @passwordNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordNotMatch;

  /// No description provided for @emailOptional.
  ///
  /// In en, this message translates to:
  /// **'Email (optional)'**
  String get emailOptional;

  /// No description provided for @emailHint.
  ///
  /// In en, this message translates to:
  /// **'Used to tag exports'**
  String get emailHint;

  /// No description provided for @emailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid email format'**
  String get emailInvalid;

  /// No description provided for @noAccountYet.
  ///
  /// In en, this message translates to:
  /// **'No account yet?'**
  String get noAccountYet;

  /// No description provided for @hasAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get hasAccount;

  /// No description provided for @goRegister.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get goRegister;

  /// No description provided for @goLogin.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get goLogin;

  /// No description provided for @loginAccountError.
  ///
  /// In en, this message translates to:
  /// **'Account not found or wrong password'**
  String get loginAccountError;

  /// No description provided for @accountExists.
  ///
  /// In en, this message translates to:
  /// **'Nickname already taken'**
  String get accountExists;

  /// No description provided for @registerSuccess.
  ///
  /// In en, this message translates to:
  /// **'Signed up and logged in'**
  String get registerSuccess;

  /// No description provided for @allDataLocal.
  ///
  /// In en, this message translates to:
  /// **'All data stays local. Passwords are encrypted.'**
  String get allDataLocal;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageFollowSystem.
  ///
  /// In en, this message translates to:
  /// **'Follow system'**
  String get languageFollowSystem;

  /// No description provided for @languageZh.
  ///
  /// In en, this message translates to:
  /// **'简体中文'**
  String get languageZh;

  /// No description provided for @languageEn.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEn;

  /// No description provided for @languageJa.
  ///
  /// In en, this message translates to:
  /// **'日本語'**
  String get languageJa;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'ja', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
    case 'ja': return AppLocalizationsJa();
    case 'zh': return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
