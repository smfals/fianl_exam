// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Flow';

  @override
  String get appSubtitle => 'FocusFlow';

  @override
  String get appTagline => 'Pomodoro · Habit · Mood';

  @override
  String get tabToday => 'Today';

  @override
  String get tabFocus => 'Focus';

  @override
  String get tabHabits => 'Habits';

  @override
  String get tabStats => 'Stats';

  @override
  String get tabProfile => 'Me';

  @override
  String get greetingMorning => 'Good morning';

  @override
  String get greetingAfternoon => 'Good afternoon';

  @override
  String get greetingEvening => 'Good evening';

  @override
  String get visitor => 'Visitor';

  @override
  String get todayFocus => 'Focus today';

  @override
  String get todayHabit => 'Habits done';

  @override
  String get startFocus => 'Start focus';

  @override
  String get goHabits => 'My habits';

  @override
  String get tipTitle => 'Tip';

  @override
  String get tipBody =>
      'After a pomodoro, take a 5-minute break to let your brain rest.';

  @override
  String get todayProgress => 'Today progress';

  @override
  String get minutesUnit => 'min';

  @override
  String get focusFocus => 'Focus';

  @override
  String get focusBreak => 'Break';

  @override
  String get focusStart => 'Start';

  @override
  String get focusPause => 'Pause';

  @override
  String get focusResume => 'Resume';

  @override
  String get focusReset => 'Reset';

  @override
  String get focusDone => 'Done';

  @override
  String get habitsTitle => 'Habits';

  @override
  String get habitsEmpty => 'No habits yet. Tap the + button to add one.';

  @override
  String get habitsNew => 'New';

  @override
  String get habitsWeek => 'This week';

  @override
  String get habitsTarget => 'Goal';

  @override
  String get habitsDone => 'Done';

  @override
  String get habitsLongPressHint => 'Long press a habit to edit or delete';

  @override
  String get edit => 'Edit';

  @override
  String get delete => 'Delete';

  @override
  String get deleteConfirm => 'This cannot be undone. Delete anyway?';

  @override
  String get cancel => 'Cancel';

  @override
  String get habitEditNew => 'New habit';

  @override
  String get habitEditExisting => 'Edit habit';

  @override
  String get habitName => 'Habit name *';

  @override
  String get habitNameHint => 'e.g. Read 30 min every day';

  @override
  String get habitNameEmpty => 'Please enter a name';

  @override
  String get habitNameTooLong => 'Name must be 20 chars or less';

  @override
  String get habitTarget => 'Weekly goal *';

  @override
  String get habitTargetHint => '1 ~ 7';

  @override
  String get habitTargetEmpty => 'Please enter a weekly goal';

  @override
  String get habitTargetInvalid => 'Please enter an integer 1 ~ 7';

  @override
  String get habitIcon => 'Choose icon';

  @override
  String get habitColor => 'Choose color';

  @override
  String get save => 'Save';

  @override
  String get saveEdit => 'Save changes';

  @override
  String get saveHabit => 'Save habit';

  @override
  String get statsTitle => 'Statistics';

  @override
  String get statsWeekFocus => 'Weekly focus time';

  @override
  String get statsCompletionRate => 'Habit completion rate';

  @override
  String get statsLongestStreak => 'Longest streak';

  @override
  String get statsTodayHabit => 'Today habits';

  @override
  String statsSource(Object min) {
    return 'Stats come from local database ($min min this week total).';
  }

  @override
  String get statsLoadError => 'Failed to load';

  @override
  String get mon => 'M';

  @override
  String get tue => 'T';

  @override
  String get wed => 'W';

  @override
  String get thu => 'T';

  @override
  String get fri => 'F';

  @override
  String get sat => 'S';

  @override
  String get sun => 'S';

  @override
  String get profileTitle => 'Me';

  @override
  String get notLoggedIn => 'Not logged in';

  @override
  String profileLaunchCount(Object count) {
    return 'FocusFlow v1.0.0 · launched $count times';
  }

  @override
  String get darkMode => 'Dark mode';

  @override
  String get workMinutes => 'Work duration';

  @override
  String get breakMinutes => 'Break duration';

  @override
  String workMinutesUnit(Object min) {
    return '$min min';
  }

  @override
  String get privatePin => 'Mood passcode';

  @override
  String get pinSet => 'Set';

  @override
  String get pinNotSet => 'Not set';

  @override
  String get exportData => 'Export data (JSON)';

  @override
  String get errorLog => 'Error log';

  @override
  String get about => 'About';

  @override
  String get logout => 'Log out';

  @override
  String get logoutConfirm =>
      'Your nickname will be cleared. Habits and sessions stay.';

  @override
  String get logoutTitle => 'Log out?';

  @override
  String get simulateError => 'Simulate error';

  @override
  String get noError => 'No errors yet 🎉';

  @override
  String get errorCount => 'No errors';

  @override
  String get editWorkMinutes => 'Work duration (min)';

  @override
  String get editBreakMinutes => 'Break duration (min)';

  @override
  String get clearPin => 'Clear mood passcode?';

  @override
  String get clearPinBody => 'Private moods will no longer be protected.';

  @override
  String get setPin => 'Set mood passcode';

  @override
  String get pinHint => '4~6 digits';

  @override
  String get pinClear => 'Clear';

  @override
  String get exporting => 'Exporting...';

  @override
  String exportSuccess(Object path) {
    return 'Exported to: $path';
  }

  @override
  String get exportFail => 'Export failed';

  @override
  String get welcomeLoginTitle => 'Welcome back';

  @override
  String get welcomeRegisterTitle => 'Join us';

  @override
  String get welcomeLoginSub => 'Sign in to continue your focus journey';

  @override
  String get welcomeRegisterSub => 'Create an account to keep your data safe';

  @override
  String get loginRegister => 'Sign in / Sign up';

  @override
  String get later => 'Maybe later, just browsing';

  @override
  String get login => 'Sign in';

  @override
  String get register => 'Sign up';

  @override
  String get registerAndLogin => 'Sign up & sign in';

  @override
  String get nickname => 'Nickname *';

  @override
  String get nicknameHint => 'e.g. Alex';

  @override
  String get nicknameEmpty => 'Please enter a nickname';

  @override
  String get nicknameTooLong => 'Nickname must be 12 chars or less';

  @override
  String get password => 'Password *';

  @override
  String get passwordHint => 'At least 6 characters';

  @override
  String get passwordEmpty => 'Please enter a password';

  @override
  String get passwordTooShort => 'Password must be at least 6 chars';

  @override
  String get confirmPassword => 'Confirm password *';

  @override
  String get confirmPasswordEmpty => 'Please enter the password again';

  @override
  String get passwordNotMatch => 'Passwords do not match';

  @override
  String get emailOptional => 'Email (optional)';

  @override
  String get emailHint => 'Used to tag exports';

  @override
  String get emailInvalid => 'Invalid email format';

  @override
  String get noAccountYet => 'No account yet?';

  @override
  String get hasAccount => 'Already have an account?';

  @override
  String get goRegister => 'Sign up';

  @override
  String get goLogin => 'Sign in';

  @override
  String get loginAccountError => 'Account not found or wrong password';

  @override
  String get accountExists => 'Nickname already taken';

  @override
  String get registerSuccess => 'Signed up and logged in';

  @override
  String get allDataLocal => 'All data stays local. Passwords are encrypted.';

  @override
  String get language => 'Language';

  @override
  String get languageFollowSystem => 'Follow system';

  @override
  String get languageZh => '简体中文';

  @override
  String get languageEn => 'English';

  @override
  String get languageJa => '日本語';

  @override
  String get greetingLateNight => 'Still up?';

  @override
  String get greetingGoodAfternoon => 'Good afternoon';

  @override
  String get defaultNickname => 'friend';

  @override
  String get focusTitle => 'Focus Timer';

  @override
  String get focusSnackWork => 'Pomodoro done! Take a break 🍅';

  @override
  String get focusSnackBreak => 'Break over, time to focus!';

  @override
  String get focusTodayRecord => 'Today\'s sessions';

  @override
  String get focusNoRecord => 'No focus sessions yet';

  @override
  String get focusStartFirst => 'Start your first pomodoro';

  @override
  String focusSessionLine(Object min, Object mode) {
    return '$min min · $mode';
  }

  @override
  String get focusModeWork => 'Work';

  @override
  String get focusModeBreak => 'Break';

  @override
  String get habitsEditAction => 'Edit habit';

  @override
  String get habitsDeleteAction => 'Delete habit';

  @override
  String get habitsDeleteTitle => 'Delete habit?';

  @override
  String habitsConfirmDelete(Object name) {
    return 'Delete \"$name\" and all its records?';
  }

  @override
  String get habitsFilterAll => 'All';

  @override
  String get habitsFilterUndone => 'Not done';

  @override
  String get habitsFilterDone => 'Done';

  @override
  String get habitsEmptyNew => 'No habits yet';

  @override
  String get habitsEmptyNewHint => 'Tap \"New\" at bottom right';

  @override
  String get habitsFilterEmpty => 'No habits in this filter';

  @override
  String get habitsFilterEmptyHint => 'Try another filter';

  @override
  String habitStreakLine(Object streak, Object target) {
    return '$streak day streak · $target/week';
  }

  @override
  String get retry => 'Retry';

  @override
  String get statsLoadFail => 'Failed to load';

  @override
  String get statsWeekFocusTitle => 'This week focus';

  @override
  String statsMaxMinutes(Object min) {
    return '$min min';
  }

  @override
  String statsSourceNote(Object totalMin) {
    return 'Stats are local DB ($totalMin min / this week).';
  }

  @override
  String get ok => 'OK';

  @override
  String get close => 'Close';
}
