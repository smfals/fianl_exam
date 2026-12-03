// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => '心 流';

  @override
  String get appSubtitle => 'FocusFlow';

  @override
  String get appTagline => '集中タイマー · 習慣 · 気分';

  @override
  String get tabToday => '今日';

  @override
  String get tabFocus => '集中';

  @override
  String get tabHabits => '習慣';

  @override
  String get tabStats => '統計';

  @override
  String get tabProfile => 'マイページ';

  @override
  String get greetingMorning => 'おはよう';

  @override
  String get greetingAfternoon => 'こんにちは';

  @override
  String get greetingEvening => 'おやすみ';

  @override
  String get visitor => 'ゲスト';

  @override
  String get todayFocus => '今日の集中';

  @override
  String get todayHabit => '習慣達成';

  @override
  String get startFocus => '集中を始める';

  @override
  String get goHabits => '習慣一覧';

  @override
  String get tipTitle => 'ヒント';

  @override
  String get tipBody => 'ポモドーロ後は5分休んで、脳をリラックスさせましょう。';

  @override
  String get todayProgress => '今日の進捗';

  @override
  String get minutesUnit => '分';

  @override
  String get focusFocus => '集中';

  @override
  String get focusBreak => '休憩';

  @override
  String get focusStart => '始める';

  @override
  String get focusPause => '一時停止';

  @override
  String get focusResume => '再開';

  @override
  String get focusReset => 'リセット';

  @override
  String get focusDone => '完了';

  @override
  String get habitsTitle => '習慣';

  @override
  String get habitsEmpty => 'まだ習慣がありません。右下のボタンで追加しましょう';

  @override
  String get habitsNew => '新規';

  @override
  String get habitsWeek => '今週';

  @override
  String get habitsTarget => '目標';

  @override
  String get habitsDone => '達成';

  @override
  String get habitsLongPressHint => '長押しで編集・削除できます';

  @override
  String get edit => '編集';

  @override
  String get delete => '削除';

  @override
  String get deleteConfirm => '削除後は元に戻せません。本当に削除しますか？';

  @override
  String get cancel => 'キャンセル';

  @override
  String get habitEditNew => '新規習慣';

  @override
  String get habitEditExisting => '習慣を編集';

  @override
  String get habitName => '習慣名 *';

  @override
  String get habitNameHint => '例：毎日30分読書';

  @override
  String get habitNameEmpty => '名前を入力してください';

  @override
  String get habitNameTooLong => '名前は20文字以内で';

  @override
  String get habitTarget => '週間目標（回）*';

  @override
  String get habitTargetHint => '1 ~ 7';

  @override
  String get habitTargetEmpty => '週間目標を入力してください';

  @override
  String get habitTargetInvalid => '1 ~ 7 の整数を入力してください';

  @override
  String get habitIcon => 'アイコンを選択';

  @override
  String get habitColor => '色を選択';

  @override
  String get save => '保存';

  @override
  String get saveEdit => '変更を保存';

  @override
  String get saveHabit => '習慣を保存';

  @override
  String get statsTitle => 'データ統計';

  @override
  String get statsWeekFocus => '今週の集中時間';

  @override
  String get statsCompletionRate => '習慣達成率';

  @override
  String get statsLongestStreak => '最長連続日数';

  @override
  String get statsTodayHabit => '今日の習慣';

  @override
  String statsSource(Object min) {
    return '統計はローカルDBに基づきます（今週合計 $min 分）。';
  }

  @override
  String get statsLoadError => '読み込みに失敗';

  @override
  String get mon => '月';

  @override
  String get tue => '火';

  @override
  String get wed => '水';

  @override
  String get thu => '木';

  @override
  String get fri => '金';

  @override
  String get sat => '土';

  @override
  String get sun => '日';

  @override
  String get profileTitle => 'マイページ';

  @override
  String get notLoggedIn => '未ログイン';

  @override
  String profileLaunchCount(Object count) {
    return 'FocusFlow v1.0.0 · 起動 $count 回';
  }

  @override
  String get darkMode => 'ダークモード';

  @override
  String get workMinutes => '作業時間';

  @override
  String get breakMinutes => '休憩時間';

  @override
  String workMinutesUnit(Object min) {
    return '$min 分';
  }

  @override
  String get privatePin => '気分のロックコード';

  @override
  String get pinSet => '設定済み';

  @override
  String get pinNotSet => '未設定';

  @override
  String get exportData => 'データをエクスポート (JSON)';

  @override
  String get errorLog => 'エラーログ';

  @override
  String get about => 'アプリについて';

  @override
  String get logout => 'ログアウト';

  @override
  String get logoutConfirm => 'ニックネームは削除されますが、習慣とデータは残ります。';

  @override
  String get logoutTitle => 'ログアウトしますか？';

  @override
  String get simulateError => 'エラーを発生させる';

  @override
  String get noError => 'エラーはまだありません 🎉';

  @override
  String get errorCount => 'エラーなし';

  @override
  String get editWorkMinutes => '作業時間（分）';

  @override
  String get editBreakMinutes => '休憩時間（分）';

  @override
  String get clearPin => 'ロックコードを削除しますか？';

  @override
  String get clearPinBody => '削除後、プライベートな気分は保護されなくなります。';

  @override
  String get setPin => 'ロックコードを設定';

  @override
  String get pinHint => '4~6桁の数字';

  @override
  String get pinClear => '削除';

  @override
  String get exporting => 'エクスポート中...';

  @override
  String exportSuccess(Object path) {
    return '保存先：$path';
  }

  @override
  String get exportFail => 'エクスポート失敗';

  @override
  String get welcomeLoginTitle => 'おかえり';

  @override
  String get welcomeRegisterTitle => 'ようこそ';

  @override
  String get welcomeLoginSub => 'アカウントに戻って集中を続けましょう';

  @override
  String get welcomeRegisterSub => 'アカウント作成でデータを安全に';

  @override
  String get loginRegister => 'ログイン / 新規登録';

  @override
  String get later => 'あとで、今は見るだけ';

  @override
  String get login => 'ログイン';

  @override
  String get register => '新規登録';

  @override
  String get registerAndLogin => '登録してログイン';

  @override
  String get nickname => 'ニックネーム *';

  @override
  String get nicknameHint => '例：たろう';

  @override
  String get nicknameEmpty => 'ニックネームを入力してください';

  @override
  String get nicknameTooLong => 'ニックネームは12文字以内で';

  @override
  String get password => 'パスワード *';

  @override
  String get passwordHint => '6文字以上';

  @override
  String get passwordEmpty => 'パスワードを入力してください';

  @override
  String get passwordTooShort => 'パスワードは6文字以上で';

  @override
  String get confirmPassword => 'パスワード確認 *';

  @override
  String get confirmPasswordEmpty => 'もう一度入力してください';

  @override
  String get passwordNotMatch => 'パスワードが一致しません';

  @override
  String get emailOptional => 'メール（任意）';

  @override
  String get emailHint => 'エクスポート時の識別用';

  @override
  String get emailInvalid => 'メール形式が正しくありません';

  @override
  String get noAccountYet => 'アカウントをお持ちでない方は';

  @override
  String get hasAccount => 'すでにアカウントをお持ちの方は';

  @override
  String get goRegister => '新規登録';

  @override
  String get goLogin => 'ログイン';

  @override
  String get loginAccountError => 'アカウントまたはパスワードが正しくありません';

  @override
  String get accountExists => 'このニックネームは既に使われています';

  @override
  String get registerSuccess => '登録完了、自動でログインしました';

  @override
  String get allDataLocal => 'データはすべて端末に保存され、パスワードは暗号化されます。';

  @override
  String get language => '言語';

  @override
  String get languageFollowSystem => 'システムに従う';

  @override
  String get languageZh => '简体中文';

  @override
  String get languageEn => 'English';

  @override
  String get languageJa => '日本語';

  @override
  String get greetingLateNight => '夜更かしですね';

  @override
  String get greetingGoodAfternoon => 'こんにちは';

  @override
  String get defaultNickname => '友よ';

  @override
  String get focusTitle => '集中タイマー';

  @override
  String get focusSnackWork => 'ポモドーロ完了！休憩しましょう 🍅';

  @override
  String get focusSnackBreak => '休憩終了、集中再開！';

  @override
  String get focusTodayRecord => '今日の記録';

  @override
  String get focusNoRecord => 'まだ集中記録はありません';

  @override
  String get focusStartFirst => '最初のポモドーロを始めましょう';

  @override
  String focusSessionLine(Object min, Object mode) {
    return '$min 分 · $mode';
  }

  @override
  String get focusModeWork => '作業';

  @override
  String get focusModeBreak => '休憩';

  @override
  String get habitsEditAction => '習慣を編集';

  @override
  String get habitsDeleteAction => '習慣を削除';

  @override
  String get habitsDeleteTitle => '習慣を削除しますか？';

  @override
  String habitsConfirmDelete(Object name) {
    return '「$name」と記録をすべて削除しますか？';
  }

  @override
  String get habitsFilterAll => 'すべて';

  @override
  String get habitsFilterUndone => '未達成';

  @override
  String get habitsFilterDone => '達成済み';

  @override
  String get habitsEmptyNew => 'まだ習慣がありません';

  @override
  String get habitsEmptyNewHint => '右下の「新規」から始めましょう';

  @override
  String get habitsFilterEmpty => 'このフィルターには習慣がありません';

  @override
  String get habitsFilterEmptyHint => 'フィルターを変えてみてください';

  @override
  String habitStreakLine(Object streak, Object target) {
    return '$streak 日連続 · 週間目標 $target 回';
  }

  @override
  String get retry => '再試行';

  @override
  String get statsLoadFail => '読み込み失敗';

  @override
  String get statsWeekFocusTitle => '今週の集中時間';

  @override
  String statsMaxMinutes(Object min) {
    return '$min 分';
  }

  @override
  String statsSourceNote(Object totalMin) {
    return '統計はローカルDBより（今週累計 $totalMin 分）。';
  }

  @override
  String get ok => 'OK';

  @override
  String get close => '閉じる';
}
