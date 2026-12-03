// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => '心流';

  @override
  String get appSubtitle => 'FocusFlow';

  @override
  String get appTagline => '专注计时 · 习惯打卡 · 心情记录';

  @override
  String get tabToday => '今日';

  @override
  String get tabFocus => '专注';

  @override
  String get tabHabits => '习惯';

  @override
  String get tabStats => '统计';

  @override
  String get tabProfile => '我的';

  @override
  String get greetingMorning => '早安';

  @override
  String get greetingAfternoon => '午安';

  @override
  String get greetingEvening => '晚安';

  @override
  String get visitor => '访客';

  @override
  String get todayFocus => '今日专注';

  @override
  String get todayHabit => '习惯完成';

  @override
  String get startFocus => '开始专注';

  @override
  String get goHabits => '我的习惯';

  @override
  String get tipTitle => '小贴士';

  @override
  String get tipBody => '完成一个番茄钟后，记得休息 5 分钟，让大脑放松一下。';

  @override
  String get todayProgress => '今日进度';

  @override
  String get minutesUnit => '分钟';

  @override
  String get focusFocus => '专注';

  @override
  String get focusBreak => '休息';

  @override
  String get focusStart => '开始';

  @override
  String get focusPause => '暂停';

  @override
  String get focusResume => '继续';

  @override
  String get focusReset => '重置';

  @override
  String get focusDone => '完成';

  @override
  String get habitsTitle => '习惯';

  @override
  String get habitsEmpty => '还没有习惯，点右下角新建一个吧';

  @override
  String get habitsNew => '新建';

  @override
  String get habitsWeek => '本周';

  @override
  String get habitsTarget => '目标';

  @override
  String get habitsDone => '已完成';

  @override
  String get habitsLongPressHint => '长按习惯可编辑或删除';

  @override
  String get edit => '编辑';

  @override
  String get delete => '删除';

  @override
  String get deleteConfirm => '删除后不可恢复，确定删除吗？';

  @override
  String get cancel => '取消';

  @override
  String get habitEditNew => '新建习惯';

  @override
  String get habitEditExisting => '编辑习惯';

  @override
  String get habitName => '习惯名称 *';

  @override
  String get habitNameHint => '例如：每天阅读 30 分钟';

  @override
  String get habitNameEmpty => '请输入习惯名称';

  @override
  String get habitNameTooLong => '名称不超过 20 个字';

  @override
  String get habitTarget => '每周目标（次）*';

  @override
  String get habitTargetHint => '1 ~ 7';

  @override
  String get habitTargetEmpty => '请输入每周目标';

  @override
  String get habitTargetInvalid => '请输入 1 ~ 7 的整数';

  @override
  String get habitIcon => '选择图标';

  @override
  String get habitColor => '选择颜色';

  @override
  String get save => '保存';

  @override
  String get saveEdit => '保存修改';

  @override
  String get saveHabit => '保存习惯';

  @override
  String get statsTitle => '数据统计';

  @override
  String get statsWeekFocus => '本周专注时长';

  @override
  String get statsCompletionRate => '习惯完成率';

  @override
  String get statsLongestStreak => '最长连续天数';

  @override
  String get statsTodayHabit => '今日习惯';

  @override
  String statsSource(Object min) {
    return '统计数据来自本地数据库（$min 分钟 / 本周累计）。';
  }

  @override
  String get statsLoadError => '加载失败';

  @override
  String get mon => '一';

  @override
  String get tue => '二';

  @override
  String get wed => '三';

  @override
  String get thu => '四';

  @override
  String get fri => '五';

  @override
  String get sat => '六';

  @override
  String get sun => '日';

  @override
  String get profileTitle => '我的';

  @override
  String get notLoggedIn => '未登录';

  @override
  String profileLaunchCount(Object count) {
    return '心流 FocusFlow  v1.0.0  ·  启动 $count 次';
  }

  @override
  String get darkMode => '深色模式';

  @override
  String get workMinutes => '工作时长';

  @override
  String get breakMinutes => '休息时长';

  @override
  String workMinutesUnit(Object min) {
    return '$min 分钟';
  }

  @override
  String get privatePin => '私密心情口令';

  @override
  String get pinSet => '已设置';

  @override
  String get pinNotSet => '未设置';

  @override
  String get exportData => '导出数据 (JSON)';

  @override
  String get errorLog => '异常记录';

  @override
  String get about => '关于';

  @override
  String get logout => '退出登录';

  @override
  String get logoutConfirm => '清除昵称后，下次打开需要重新填写。习惯与专注数据保留。';

  @override
  String get logoutTitle => '退出登录？';

  @override
  String get simulateError => '模拟异常';

  @override
  String get noError => '暂无异常记录 🎉';

  @override
  String get errorCount => '暂无异常';

  @override
  String get editWorkMinutes => '工作时长（分钟）';

  @override
  String get editBreakMinutes => '休息时长（分钟）';

  @override
  String get clearPin => '清除私密口令？';

  @override
  String get clearPinBody => '清除后私密心情不再受保护。';

  @override
  String get setPin => '设置私密心情口令';

  @override
  String get pinHint => '4~6 位数字';

  @override
  String get pinClear => '清除';

  @override
  String get exporting => '正在导出...';

  @override
  String exportSuccess(Object path) {
    return '已导出到：$path';
  }

  @override
  String get exportFail => '导出失败';

  @override
  String get welcomeLoginTitle => '欢迎回来';

  @override
  String get welcomeRegisterTitle => '欢迎加入';

  @override
  String get welcomeLoginSub => '登录账号继续你的专注之旅';

  @override
  String get welcomeRegisterSub => '创建一个账号，数据更安全';

  @override
  String get loginRegister => '登录 / 注册';

  @override
  String get later => '稍后再说，先逛逛';

  @override
  String get login => '登录';

  @override
  String get register => '注册';

  @override
  String get registerAndLogin => '注册并登录';

  @override
  String get nickname => '昵称 *';

  @override
  String get nicknameHint => '例如：小明';

  @override
  String get nicknameEmpty => '请输入昵称';

  @override
  String get nicknameTooLong => '昵称不超过 12 字';

  @override
  String get password => '密码 *';

  @override
  String get passwordHint => '至少 6 位';

  @override
  String get passwordEmpty => '请输入密码';

  @override
  String get passwordTooShort => '密码至少 6 位';

  @override
  String get confirmPassword => '确认密码 *';

  @override
  String get confirmPasswordEmpty => '请再次输入密码';

  @override
  String get passwordNotMatch => '两次输入的密码不一致';

  @override
  String get emailOptional => '邮箱（可选）';

  @override
  String get emailHint => '用于导出数据时标记身份';

  @override
  String get emailInvalid => '邮箱格式不正确';

  @override
  String get noAccountYet => '还没有账号？';

  @override
  String get hasAccount => '已有账号？';

  @override
  String get goRegister => '去注册';

  @override
  String get goLogin => '去登录';

  @override
  String get loginAccountError => '账号不存在或密码错误';

  @override
  String get accountExists => '该昵称已被注册';

  @override
  String get registerSuccess => '注册成功，已自动登录';

  @override
  String get allDataLocal => '所有数据保存在本地，密码经系统加密存储，不会上传。';

  @override
  String get language => '应用语言';

  @override
  String get languageFollowSystem => '跟随系统';

  @override
  String get languageZh => '简体中文';

  @override
  String get languageEn => 'English';

  @override
  String get languageJa => '日本語';

  @override
  String get greetingLateNight => '夜深了';

  @override
  String get greetingGoodAfternoon => '下午好';

  @override
  String get defaultNickname => '同学';

  @override
  String get focusTitle => '专注计时';

  @override
  String get focusSnackWork => '完成一个番茄钟！休息一下吧 🍅';

  @override
  String get focusSnackBreak => '休息结束，开始新一轮专注！';

  @override
  String get focusTodayRecord => '今日记录';

  @override
  String get focusNoRecord => '还没有专注记录';

  @override
  String get focusStartFirst => '开始第一个番茄钟吧';

  @override
  String focusSessionLine(Object min, Object mode) {
    return '$min 分钟 $mode';
  }

  @override
  String get focusModeWork => '工作';

  @override
  String get focusModeBreak => '休息';

  @override
  String get habitsEditAction => '编辑习惯';

  @override
  String get habitsDeleteAction => '删除习惯';

  @override
  String get habitsDeleteTitle => '删除习惯？';

  @override
  String habitsConfirmDelete(Object name) {
    return '确定删除「$name」及其所有打卡记录？';
  }

  @override
  String get habitsFilterAll => '全部';

  @override
  String get habitsFilterUndone => '未完成';

  @override
  String get habitsFilterDone => '已完成';

  @override
  String get habitsEmptyNew => '还没有习惯';

  @override
  String get habitsEmptyNewHint => '点右下角「新建」开始';

  @override
  String get habitsFilterEmpty => '当前筛选下没有习惯';

  @override
  String get habitsFilterEmptyHint => '切换筛选看看';

  @override
  String habitStreakLine(Object streak, Object target) {
    return '连续 $streak 天 · 每周目标 $target 次';
  }

  @override
  String get retry => '重试';

  @override
  String get statsLoadFail => '加载失败';

  @override
  String get statsWeekFocusTitle => '本周专注时长';

  @override
  String statsMaxMinutes(Object min) {
    return '$min 分钟';
  }

  @override
  String statsSourceNote(Object totalMin) {
    return '统计数据来自本地数据库（$totalMin 分钟 / 本周累计）。';
  }

  @override
  String get ok => '确定';

  @override
  String get close => '关闭';
}
