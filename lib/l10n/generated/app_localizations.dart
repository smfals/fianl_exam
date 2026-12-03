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
/// import 'generated/app_localizations.dart';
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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
    Locale('en'),
    Locale('ja'),
    Locale('zh'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In zh, this message translates to:
  /// **'心流'**
  String get appTitle;

  /// No description provided for @appSubtitle.
  ///
  /// In zh, this message translates to:
  /// **'FocusFlow'**
  String get appSubtitle;

  /// No description provided for @appTagline.
  ///
  /// In zh, this message translates to:
  /// **'专注计时 · 习惯打卡 · 心情记录'**
  String get appTagline;

  /// No description provided for @tabToday.
  ///
  /// In zh, this message translates to:
  /// **'今日'**
  String get tabToday;

  /// No description provided for @tabFocus.
  ///
  /// In zh, this message translates to:
  /// **'专注'**
  String get tabFocus;

  /// No description provided for @tabHabits.
  ///
  /// In zh, this message translates to:
  /// **'习惯'**
  String get tabHabits;

  /// No description provided for @tabStats.
  ///
  /// In zh, this message translates to:
  /// **'统计'**
  String get tabStats;

  /// No description provided for @tabProfile.
  ///
  /// In zh, this message translates to:
  /// **'我的'**
  String get tabProfile;

  /// No description provided for @greetingMorning.
  ///
  /// In zh, this message translates to:
  /// **'早安'**
  String get greetingMorning;

  /// No description provided for @greetingAfternoon.
  ///
  /// In zh, this message translates to:
  /// **'午安'**
  String get greetingAfternoon;

  /// No description provided for @greetingEvening.
  ///
  /// In zh, this message translates to:
  /// **'晚安'**
  String get greetingEvening;

  /// No description provided for @visitor.
  ///
  /// In zh, this message translates to:
  /// **'访客'**
  String get visitor;

  /// No description provided for @todayFocus.
  ///
  /// In zh, this message translates to:
  /// **'今日专注'**
  String get todayFocus;

  /// No description provided for @todayHabit.
  ///
  /// In zh, this message translates to:
  /// **'习惯完成'**
  String get todayHabit;

  /// No description provided for @startFocus.
  ///
  /// In zh, this message translates to:
  /// **'开始专注'**
  String get startFocus;

  /// No description provided for @goHabits.
  ///
  /// In zh, this message translates to:
  /// **'我的习惯'**
  String get goHabits;

  /// No description provided for @tipTitle.
  ///
  /// In zh, this message translates to:
  /// **'小贴士'**
  String get tipTitle;

  /// No description provided for @tipBody.
  ///
  /// In zh, this message translates to:
  /// **'完成一个番茄钟后，记得休息 5 分钟，让大脑放松一下。'**
  String get tipBody;

  /// No description provided for @todayProgress.
  ///
  /// In zh, this message translates to:
  /// **'今日进度'**
  String get todayProgress;

  /// No description provided for @minutesUnit.
  ///
  /// In zh, this message translates to:
  /// **'分钟'**
  String get minutesUnit;

  /// No description provided for @focusFocus.
  ///
  /// In zh, this message translates to:
  /// **'专注'**
  String get focusFocus;

  /// No description provided for @focusBreak.
  ///
  /// In zh, this message translates to:
  /// **'休息'**
  String get focusBreak;

  /// No description provided for @focusStart.
  ///
  /// In zh, this message translates to:
  /// **'开始'**
  String get focusStart;

  /// No description provided for @focusPause.
  ///
  /// In zh, this message translates to:
  /// **'暂停'**
  String get focusPause;

  /// No description provided for @focusResume.
  ///
  /// In zh, this message translates to:
  /// **'继续'**
  String get focusResume;

  /// No description provided for @focusReset.
  ///
  /// In zh, this message translates to:
  /// **'重置'**
  String get focusReset;

  /// No description provided for @focusDone.
  ///
  /// In zh, this message translates to:
  /// **'完成'**
  String get focusDone;

  /// No description provided for @habitsTitle.
  ///
  /// In zh, this message translates to:
  /// **'习惯'**
  String get habitsTitle;

  /// No description provided for @habitsEmpty.
  ///
  /// In zh, this message translates to:
  /// **'还没有习惯，点右下角新建一个吧'**
  String get habitsEmpty;

  /// No description provided for @habitsNew.
  ///
  /// In zh, this message translates to:
  /// **'新建'**
  String get habitsNew;

  /// No description provided for @habitsWeek.
  ///
  /// In zh, this message translates to:
  /// **'本周'**
  String get habitsWeek;

  /// No description provided for @habitsTarget.
  ///
  /// In zh, this message translates to:
  /// **'目标'**
  String get habitsTarget;

  /// No description provided for @habitsDone.
  ///
  /// In zh, this message translates to:
  /// **'已完成'**
  String get habitsDone;

  /// No description provided for @habitsLongPressHint.
  ///
  /// In zh, this message translates to:
  /// **'长按习惯可编辑或删除'**
  String get habitsLongPressHint;

  /// No description provided for @edit.
  ///
  /// In zh, this message translates to:
  /// **'编辑'**
  String get edit;

  /// No description provided for @delete.
  ///
  /// In zh, this message translates to:
  /// **'删除'**
  String get delete;

  /// No description provided for @deleteConfirm.
  ///
  /// In zh, this message translates to:
  /// **'删除后不可恢复，确定删除吗？'**
  String get deleteConfirm;

  /// No description provided for @cancel.
  ///
  /// In zh, this message translates to:
  /// **'取消'**
  String get cancel;

  /// No description provided for @habitEditNew.
  ///
  /// In zh, this message translates to:
  /// **'新建习惯'**
  String get habitEditNew;

  /// No description provided for @habitEditExisting.
  ///
  /// In zh, this message translates to:
  /// **'编辑习惯'**
  String get habitEditExisting;

  /// No description provided for @habitName.
  ///
  /// In zh, this message translates to:
  /// **'习惯名称 *'**
  String get habitName;

  /// No description provided for @habitNameHint.
  ///
  /// In zh, this message translates to:
  /// **'例如：每天阅读 30 分钟'**
  String get habitNameHint;

  /// No description provided for @habitNameEmpty.
  ///
  /// In zh, this message translates to:
  /// **'请输入习惯名称'**
  String get habitNameEmpty;

  /// No description provided for @habitNameTooLong.
  ///
  /// In zh, this message translates to:
  /// **'名称不超过 20 个字'**
  String get habitNameTooLong;

  /// No description provided for @habitTarget.
  ///
  /// In zh, this message translates to:
  /// **'每周目标（次）*'**
  String get habitTarget;

  /// No description provided for @habitTargetHint.
  ///
  /// In zh, this message translates to:
  /// **'1 ~ 7'**
  String get habitTargetHint;

  /// No description provided for @habitTargetEmpty.
  ///
  /// In zh, this message translates to:
  /// **'请输入每周目标'**
  String get habitTargetEmpty;

  /// No description provided for @habitTargetInvalid.
  ///
  /// In zh, this message translates to:
  /// **'请输入 1 ~ 7 的整数'**
  String get habitTargetInvalid;

  /// No description provided for @habitIcon.
  ///
  /// In zh, this message translates to:
  /// **'选择图标'**
  String get habitIcon;

  /// No description provided for @habitColor.
  ///
  /// In zh, this message translates to:
  /// **'选择颜色'**
  String get habitColor;

  /// No description provided for @save.
  ///
  /// In zh, this message translates to:
  /// **'保存'**
  String get save;

  /// No description provided for @saveEdit.
  ///
  /// In zh, this message translates to:
  /// **'保存修改'**
  String get saveEdit;

  /// No description provided for @saveHabit.
  ///
  /// In zh, this message translates to:
  /// **'保存习惯'**
  String get saveHabit;

  /// No description provided for @statsTitle.
  ///
  /// In zh, this message translates to:
  /// **'数据统计'**
  String get statsTitle;

  /// No description provided for @statsWeekFocus.
  ///
  /// In zh, this message translates to:
  /// **'本周专注时长'**
  String get statsWeekFocus;

  /// No description provided for @statsCompletionRate.
  ///
  /// In zh, this message translates to:
  /// **'习惯完成率'**
  String get statsCompletionRate;

  /// No description provided for @statsLongestStreak.
  ///
  /// In zh, this message translates to:
  /// **'最长连续天数'**
  String get statsLongestStreak;

  /// No description provided for @statsTodayHabit.
  ///
  /// In zh, this message translates to:
  /// **'今日习惯'**
  String get statsTodayHabit;

  /// No description provided for @statsSource.
  ///
  /// In zh, this message translates to:
  /// **'统计数据来自本地数据库（{min} 分钟 / 本周累计）。'**
  String statsSource(Object min);

  /// No description provided for @statsLoadError.
  ///
  /// In zh, this message translates to:
  /// **'加载失败'**
  String get statsLoadError;

  /// No description provided for @mon.
  ///
  /// In zh, this message translates to:
  /// **'一'**
  String get mon;

  /// No description provided for @tue.
  ///
  /// In zh, this message translates to:
  /// **'二'**
  String get tue;

  /// No description provided for @wed.
  ///
  /// In zh, this message translates to:
  /// **'三'**
  String get wed;

  /// No description provided for @thu.
  ///
  /// In zh, this message translates to:
  /// **'四'**
  String get thu;

  /// No description provided for @fri.
  ///
  /// In zh, this message translates to:
  /// **'五'**
  String get fri;

  /// No description provided for @sat.
  ///
  /// In zh, this message translates to:
  /// **'六'**
  String get sat;

  /// No description provided for @sun.
  ///
  /// In zh, this message translates to:
  /// **'日'**
  String get sun;

  /// No description provided for @profileTitle.
  ///
  /// In zh, this message translates to:
  /// **'我的'**
  String get profileTitle;

  /// No description provided for @notLoggedIn.
  ///
  /// In zh, this message translates to:
  /// **'未登录'**
  String get notLoggedIn;

  /// No description provided for @profileLaunchCount.
  ///
  /// In zh, this message translates to:
  /// **'心流 FocusFlow  v1.0.0  ·  启动 {count} 次'**
  String profileLaunchCount(Object count);

  /// No description provided for @darkMode.
  ///
  /// In zh, this message translates to:
  /// **'深色模式'**
  String get darkMode;

  /// No description provided for @workMinutes.
  ///
  /// In zh, this message translates to:
  /// **'工作时长'**
  String get workMinutes;

  /// No description provided for @breakMinutes.
  ///
  /// In zh, this message translates to:
  /// **'休息时长'**
  String get breakMinutes;

  /// No description provided for @workMinutesUnit.
  ///
  /// In zh, this message translates to:
  /// **'{min} 分钟'**
  String workMinutesUnit(Object min);

  /// No description provided for @privatePin.
  ///
  /// In zh, this message translates to:
  /// **'私密心情口令'**
  String get privatePin;

  /// No description provided for @pinSet.
  ///
  /// In zh, this message translates to:
  /// **'已设置'**
  String get pinSet;

  /// No description provided for @pinNotSet.
  ///
  /// In zh, this message translates to:
  /// **'未设置'**
  String get pinNotSet;

  /// No description provided for @exportData.
  ///
  /// In zh, this message translates to:
  /// **'导出数据 (JSON)'**
  String get exportData;

  /// No description provided for @errorLog.
  ///
  /// In zh, this message translates to:
  /// **'异常记录'**
  String get errorLog;

  /// No description provided for @about.
  ///
  /// In zh, this message translates to:
  /// **'关于'**
  String get about;

  /// No description provided for @logout.
  ///
  /// In zh, this message translates to:
  /// **'退出登录'**
  String get logout;

  /// No description provided for @logoutConfirm.
  ///
  /// In zh, this message translates to:
  /// **'清除昵称后，下次打开需要重新填写。习惯与专注数据保留。'**
  String get logoutConfirm;

  /// No description provided for @logoutTitle.
  ///
  /// In zh, this message translates to:
  /// **'退出登录？'**
  String get logoutTitle;

  /// No description provided for @simulateError.
  ///
  /// In zh, this message translates to:
  /// **'模拟异常'**
  String get simulateError;

  /// No description provided for @noError.
  ///
  /// In zh, this message translates to:
  /// **'暂无异常记录 🎉'**
  String get noError;

  /// No description provided for @errorCount.
  ///
  /// In zh, this message translates to:
  /// **'暂无异常'**
  String get errorCount;

  /// No description provided for @editWorkMinutes.
  ///
  /// In zh, this message translates to:
  /// **'工作时长（分钟）'**
  String get editWorkMinutes;

  /// No description provided for @editBreakMinutes.
  ///
  /// In zh, this message translates to:
  /// **'休息时长（分钟）'**
  String get editBreakMinutes;

  /// No description provided for @clearPin.
  ///
  /// In zh, this message translates to:
  /// **'清除私密口令？'**
  String get clearPin;

  /// No description provided for @clearPinBody.
  ///
  /// In zh, this message translates to:
  /// **'清除后私密心情不再受保护。'**
  String get clearPinBody;

  /// No description provided for @setPin.
  ///
  /// In zh, this message translates to:
  /// **'设置私密心情口令'**
  String get setPin;

  /// No description provided for @pinHint.
  ///
  /// In zh, this message translates to:
  /// **'4~6 位数字'**
  String get pinHint;

  /// No description provided for @pinClear.
  ///
  /// In zh, this message translates to:
  /// **'清除'**
  String get pinClear;

  /// No description provided for @exporting.
  ///
  /// In zh, this message translates to:
  /// **'正在导出...'**
  String get exporting;

  /// No description provided for @exportSuccess.
  ///
  /// In zh, this message translates to:
  /// **'已导出到：{path}'**
  String exportSuccess(Object path);

  /// No description provided for @exportFail.
  ///
  /// In zh, this message translates to:
  /// **'导出失败'**
  String get exportFail;

  /// No description provided for @welcomeLoginTitle.
  ///
  /// In zh, this message translates to:
  /// **'欢迎回来'**
  String get welcomeLoginTitle;

  /// No description provided for @welcomeRegisterTitle.
  ///
  /// In zh, this message translates to:
  /// **'欢迎加入'**
  String get welcomeRegisterTitle;

  /// No description provided for @welcomeLoginSub.
  ///
  /// In zh, this message translates to:
  /// **'登录账号继续你的专注之旅'**
  String get welcomeLoginSub;

  /// No description provided for @welcomeRegisterSub.
  ///
  /// In zh, this message translates to:
  /// **'创建一个账号，数据更安全'**
  String get welcomeRegisterSub;

  /// No description provided for @loginRegister.
  ///
  /// In zh, this message translates to:
  /// **'登录 / 注册'**
  String get loginRegister;

  /// No description provided for @later.
  ///
  /// In zh, this message translates to:
  /// **'稍后再说，先逛逛'**
  String get later;

  /// No description provided for @login.
  ///
  /// In zh, this message translates to:
  /// **'登录'**
  String get login;

  /// No description provided for @register.
  ///
  /// In zh, this message translates to:
  /// **'注册'**
  String get register;

  /// No description provided for @registerAndLogin.
  ///
  /// In zh, this message translates to:
  /// **'注册并登录'**
  String get registerAndLogin;

  /// No description provided for @nickname.
  ///
  /// In zh, this message translates to:
  /// **'昵称 *'**
  String get nickname;

  /// No description provided for @nicknameHint.
  ///
  /// In zh, this message translates to:
  /// **'例如：小明'**
  String get nicknameHint;

  /// No description provided for @nicknameEmpty.
  ///
  /// In zh, this message translates to:
  /// **'请输入昵称'**
  String get nicknameEmpty;

  /// No description provided for @nicknameTooLong.
  ///
  /// In zh, this message translates to:
  /// **'昵称不超过 12 字'**
  String get nicknameTooLong;

  /// No description provided for @password.
  ///
  /// In zh, this message translates to:
  /// **'密码 *'**
  String get password;

  /// No description provided for @passwordHint.
  ///
  /// In zh, this message translates to:
  /// **'至少 6 位'**
  String get passwordHint;

  /// No description provided for @passwordEmpty.
  ///
  /// In zh, this message translates to:
  /// **'请输入密码'**
  String get passwordEmpty;

  /// No description provided for @passwordTooShort.
  ///
  /// In zh, this message translates to:
  /// **'密码至少 6 位'**
  String get passwordTooShort;

  /// No description provided for @confirmPassword.
  ///
  /// In zh, this message translates to:
  /// **'确认密码 *'**
  String get confirmPassword;

  /// No description provided for @confirmPasswordEmpty.
  ///
  /// In zh, this message translates to:
  /// **'请再次输入密码'**
  String get confirmPasswordEmpty;

  /// No description provided for @passwordNotMatch.
  ///
  /// In zh, this message translates to:
  /// **'两次输入的密码不一致'**
  String get passwordNotMatch;

  /// No description provided for @emailOptional.
  ///
  /// In zh, this message translates to:
  /// **'邮箱（可选）'**
  String get emailOptional;

  /// No description provided for @emailHint.
  ///
  /// In zh, this message translates to:
  /// **'用于导出数据时标记身份'**
  String get emailHint;

  /// No description provided for @emailInvalid.
  ///
  /// In zh, this message translates to:
  /// **'邮箱格式不正确'**
  String get emailInvalid;

  /// No description provided for @noAccountYet.
  ///
  /// In zh, this message translates to:
  /// **'还没有账号？'**
  String get noAccountYet;

  /// No description provided for @hasAccount.
  ///
  /// In zh, this message translates to:
  /// **'已有账号？'**
  String get hasAccount;

  /// No description provided for @goRegister.
  ///
  /// In zh, this message translates to:
  /// **'去注册'**
  String get goRegister;

  /// No description provided for @goLogin.
  ///
  /// In zh, this message translates to:
  /// **'去登录'**
  String get goLogin;

  /// No description provided for @loginAccountError.
  ///
  /// In zh, this message translates to:
  /// **'账号不存在或密码错误'**
  String get loginAccountError;

  /// No description provided for @accountExists.
  ///
  /// In zh, this message translates to:
  /// **'该昵称已被注册'**
  String get accountExists;

  /// No description provided for @registerSuccess.
  ///
  /// In zh, this message translates to:
  /// **'注册成功，已自动登录'**
  String get registerSuccess;

  /// No description provided for @allDataLocal.
  ///
  /// In zh, this message translates to:
  /// **'所有数据保存在本地，密码经系统加密存储，不会上传。'**
  String get allDataLocal;

  /// No description provided for @language.
  ///
  /// In zh, this message translates to:
  /// **'应用语言'**
  String get language;

  /// No description provided for @languageFollowSystem.
  ///
  /// In zh, this message translates to:
  /// **'跟随系统'**
  String get languageFollowSystem;

  /// No description provided for @languageZh.
  ///
  /// In zh, this message translates to:
  /// **'简体中文'**
  String get languageZh;

  /// No description provided for @languageEn.
  ///
  /// In zh, this message translates to:
  /// **'English'**
  String get languageEn;

  /// No description provided for @languageJa.
  ///
  /// In zh, this message translates to:
  /// **'日本語'**
  String get languageJa;

  /// No description provided for @greetingLateNight.
  ///
  /// In zh, this message translates to:
  /// **'夜深了'**
  String get greetingLateNight;

  /// No description provided for @greetingGoodAfternoon.
  ///
  /// In zh, this message translates to:
  /// **'下午好'**
  String get greetingGoodAfternoon;

  /// No description provided for @defaultNickname.
  ///
  /// In zh, this message translates to:
  /// **'同学'**
  String get defaultNickname;

  /// No description provided for @focusTitle.
  ///
  /// In zh, this message translates to:
  /// **'专注计时'**
  String get focusTitle;

  /// No description provided for @focusSnackWork.
  ///
  /// In zh, this message translates to:
  /// **'完成一个番茄钟！休息一下吧 🍅'**
  String get focusSnackWork;

  /// No description provided for @focusSnackBreak.
  ///
  /// In zh, this message translates to:
  /// **'休息结束，开始新一轮专注！'**
  String get focusSnackBreak;

  /// No description provided for @focusTodayRecord.
  ///
  /// In zh, this message translates to:
  /// **'今日记录'**
  String get focusTodayRecord;

  /// No description provided for @focusNoRecord.
  ///
  /// In zh, this message translates to:
  /// **'还没有专注记录'**
  String get focusNoRecord;

  /// No description provided for @focusStartFirst.
  ///
  /// In zh, this message translates to:
  /// **'开始第一个番茄钟吧'**
  String get focusStartFirst;

  /// No description provided for @focusSessionLine.
  ///
  /// In zh, this message translates to:
  /// **'{min} 分钟 {mode}'**
  String focusSessionLine(Object min, Object mode);

  /// No description provided for @focusModeWork.
  ///
  /// In zh, this message translates to:
  /// **'工作'**
  String get focusModeWork;

  /// No description provided for @focusModeBreak.
  ///
  /// In zh, this message translates to:
  /// **'休息'**
  String get focusModeBreak;

  /// No description provided for @habitsEditAction.
  ///
  /// In zh, this message translates to:
  /// **'编辑习惯'**
  String get habitsEditAction;

  /// No description provided for @habitsDeleteAction.
  ///
  /// In zh, this message translates to:
  /// **'删除习惯'**
  String get habitsDeleteAction;

  /// No description provided for @habitsDeleteTitle.
  ///
  /// In zh, this message translates to:
  /// **'删除习惯？'**
  String get habitsDeleteTitle;

  /// No description provided for @habitsConfirmDelete.
  ///
  /// In zh, this message translates to:
  /// **'确定删除「{name}」及其所有打卡记录？'**
  String habitsConfirmDelete(Object name);

  /// No description provided for @habitsFilterAll.
  ///
  /// In zh, this message translates to:
  /// **'全部'**
  String get habitsFilterAll;

  /// No description provided for @habitsFilterUndone.
  ///
  /// In zh, this message translates to:
  /// **'未完成'**
  String get habitsFilterUndone;

  /// No description provided for @habitsFilterDone.
  ///
  /// In zh, this message translates to:
  /// **'已完成'**
  String get habitsFilterDone;

  /// No description provided for @habitsEmptyNew.
  ///
  /// In zh, this message translates to:
  /// **'还没有习惯'**
  String get habitsEmptyNew;

  /// No description provided for @habitsEmptyNewHint.
  ///
  /// In zh, this message translates to:
  /// **'点右下角「新建」开始'**
  String get habitsEmptyNewHint;

  /// No description provided for @habitsFilterEmpty.
  ///
  /// In zh, this message translates to:
  /// **'当前筛选下没有习惯'**
  String get habitsFilterEmpty;

  /// No description provided for @habitsFilterEmptyHint.
  ///
  /// In zh, this message translates to:
  /// **'切换筛选看看'**
  String get habitsFilterEmptyHint;

  /// No description provided for @habitStreakLine.
  ///
  /// In zh, this message translates to:
  /// **'连续 {streak} 天 · 每周目标 {target} 次'**
  String habitStreakLine(Object streak, Object target);

  /// No description provided for @retry.
  ///
  /// In zh, this message translates to:
  /// **'重试'**
  String get retry;

  /// No description provided for @statsLoadFail.
  ///
  /// In zh, this message translates to:
  /// **'加载失败'**
  String get statsLoadFail;

  /// No description provided for @statsWeekFocusTitle.
  ///
  /// In zh, this message translates to:
  /// **'本周专注时长'**
  String get statsWeekFocusTitle;

  /// No description provided for @statsMaxMinutes.
  ///
  /// In zh, this message translates to:
  /// **'{min} 分钟'**
  String statsMaxMinutes(Object min);

  /// No description provided for @statsSourceNote.
  ///
  /// In zh, this message translates to:
  /// **'统计数据来自本地数据库（{totalMin} 分钟 / 本周累计）。'**
  String statsSourceNote(Object totalMin);

  /// No description provided for @ok.
  ///
  /// In zh, this message translates to:
  /// **'确定'**
  String get ok;

  /// No description provided for @close.
  ///
  /// In zh, this message translates to:
  /// **'关闭'**
  String get close;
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
      <String>['en', 'ja', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ja':
      return AppLocalizationsJa();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
