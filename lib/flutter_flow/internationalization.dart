import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kLocaleStorageKey = '__locale_key__';

class FFLocalizations {
  FFLocalizations(this.locale);

  final Locale locale;

  static FFLocalizations of(BuildContext context) =>
      Localizations.of<FFLocalizations>(context, FFLocalizations)!;

  static List<String> languages() => ['en', 'ja'];

  static late SharedPreferences _prefs;
  static Future initialize() async =>
      _prefs = await SharedPreferences.getInstance();
  static Future storeLocale(String locale) =>
      _prefs.setString(_kLocaleStorageKey, locale);
  static Locale? getStoredLocale() {
    final locale = _prefs.getString(_kLocaleStorageKey);
    return locale != null && locale.isNotEmpty ? createLocale(locale) : null;
  }

  String get languageCode => locale.toString();
  String? get languageShortCode =>
      _languagesWithShortCode.contains(locale.toString())
          ? '${locale.toString()}_short'
          : null;
  int get languageIndex => languages().contains(languageCode)
      ? languages().indexOf(languageCode)
      : 0;

  String getText(String key) =>
      (kTranslationsMap[key] ?? {})[locale.toString()] ?? '';

  String getVariableText({
    String? enText = '',
    String? jaText = '',
  }) =>
      [enText, jaText][languageIndex] ?? '';

  static const Set<String> _languagesWithShortCode = {
    'ar',
    'az',
    'ca',
    'cs',
    'da',
    'de',
    'dv',
    'en',
    'es',
    'et',
    'fi',
    'fr',
    'gr',
    'he',
    'hi',
    'hu',
    'it',
    'km',
    'ku',
    'mn',
    'ms',
    'no',
    'pt',
    'ro',
    'ru',
    'rw',
    'sv',
    'th',
    'uk',
    'vi',
  };
}

/// Used if the locale is not supported by GlobalMaterialLocalizations.
class FallbackMaterialLocalizationDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const FallbackMaterialLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<MaterialLocalizations> load(Locale locale) async =>
      SynchronousFuture<MaterialLocalizations>(
        const DefaultMaterialLocalizations(),
      );

  @override
  bool shouldReload(FallbackMaterialLocalizationDelegate old) => false;
}

/// Used if the locale is not supported by GlobalCupertinoLocalizations.
class FallbackCupertinoLocalizationDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const FallbackCupertinoLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      SynchronousFuture<CupertinoLocalizations>(
        const DefaultCupertinoLocalizations(),
      );

  @override
  bool shouldReload(FallbackCupertinoLocalizationDelegate old) => false;
}

class FFLocalizationsDelegate extends LocalizationsDelegate<FFLocalizations> {
  const FFLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<FFLocalizations> load(Locale locale) =>
      SynchronousFuture<FFLocalizations>(FFLocalizations(locale));

  @override
  bool shouldReload(FFLocalizationsDelegate old) => false;
}

Locale createLocale(String language) => language.contains('_')
    ? Locale.fromSubtags(
        languageCode: language.split('_').first,
        scriptCode: language.split('_').last,
      )
    : Locale(language);

bool _isSupportedLocale(Locale locale) {
  final language = locale.toString();
  return FFLocalizations.languages().contains(
    language.endsWith('_')
        ? language.substring(0, language.length - 1)
        : language,
  );
}

final kTranslationsMap = <Map<String, Map<String, String>>>[
  // onboardPage1
  {
    '0m46zklt': {
      'en': '話す準備はできた？\n英語を簡単にしよう！',
      'ja': '話す準備はできましたか？\n日本語を簡単にしよう！',
    },
    'grndiaag': {
      'en': 'Start Now!',
      'ja': '今すぐ始めましょう！',
    },
    'hofb2zg1': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // createWithEmail
  {
    '6sm4skub': {
      'en': 'Email Address',
      'ja': '電子メールアドレス',
    },
    'hoddcd2k': {
      'en': '*',
      'ja': '*',
    },
    'uwgncd3z': {
      'en': 'Enter your email address',
      'ja': 'メールアドレスを入力してください',
    },
    'kky79gm0': {
      'en': 'Password',
      'ja': 'パスワード',
    },
    'mz7wmnr2': {
      'en': '*',
      'ja': '*',
    },
    'qrc79pdu': {
      'en': 'Enter your password',
      'ja': 'パスワードを入力してください',
    },
    'hwpll36g': {
      'en':
          '8 or more characters including half-width alphanumeric characters and symbols',
      'ja': '半角英数字および記号を含む8文字以上',
    },
    'p7luumhw': {
      'en': 'Confirm Password',
      'ja': 'パスワードを認証する',
    },
    'uojbhzpa': {
      'en': '*',
      'ja': '*',
    },
    '2zqtkqjb': {
      'en': 'Confirm your password',
      'ja': 'パスワードを確認してください',
    },
    'xzlp8bfm': {
      'en':
          '8 or more characters including half-width alphanumeric characters and symbols',
      'ja': '半角英数字および記号を含む8文字以上',
    },
    'qhjkbdxq': {
      'en': 'Next',
      'ja': '次',
    },
    'mugjq7ns': {
      'en': 'Enter your email address is required',
      'ja': 'メールアドレスの入力は必須です',
    },
    'fwgmrcry': {
      'en': 'Please choose an option from the dropdown',
      'ja': 'ドロップダウンからオプションを選択してください',
    },
    'mfrw5j5u': {
      'en': 'Enter your password is required',
      'ja': 'パスワードの入力が必要です',
    },
    '57oqep9m': {
      'en': 'Please choose an option from the dropdown',
      'ja': 'ドロップダウンからオプションを選択してください',
    },
    'rt442amh': {
      'en': 'Confirm your password is required',
      'ja': 'パスワードの確認が必要です',
    },
    'jzc08kds': {
      'en': 'Please choose an option from the dropdown',
      'ja': 'ドロップダウンからオプションを選択してください',
    },
    'g8lxxlai': {
      'en': 'Create Account with Email',
      'ja': 'メールでアカウントを作成',
    },
    'rcyb7zra': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // verification-not-used
  {
    'jder9wqf': {
      'en': 'Create Account with Email',
      'ja': 'メールでアカウントを作成',
    },
    'bvw02xn6': {
      'en': 'A verification email has been sent',
      'ja': '確認メールが送信されました',
    },
    'b80a028j': {
      'en': 'Please enter the verification code provide in your email address',
      'ja': 'メールアドレスに記載されている確認コードを入力してください',
    },
    '48182hn5': {
      'en': 'Verification code',
      'ja': '検証コード',
    },
    'qql3lplr': {
      'en': '*',
      'ja': '*',
    },
    'bwgys8s5': {
      'en': 'Enter verification code',
      'ja': '確認コードを入力してください',
    },
    '7j7656s4': {
      'en': 'Next',
      'ja': '次',
    },
    '9jsop18v': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // success-not-used
  {
    'zujkl74s': {
      'en': 'Create Account with Email',
      'ja': 'メールでアカウントを作成',
    },
    'shra0vgu': {
      'en': 'A verification email has been sent',
      'ja': '確認メールが送信されました',
    },
    'v9jxqkfu': {
      'en': 'Please enter the verification code provide in your email address',
      'ja': 'メールアドレスに記載されている確認コードを入力してください',
    },
    'g18a8cob': {
      'en': 'Verification code',
      'ja': '検証コード',
    },
    'i58ie0up': {
      'en': '*',
      'ja': '*',
    },
    '4lbomjxn': {
      'en': 'Enter verification code',
      'ja': '確認コードを入力してください',
    },
    'k1wi0e5r': {
      'en': 'Next',
      'ja': '次',
    },
    'dw52jfw9': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // chooseUsername
  {
    '46pj09lv': {
      'en': 'Choose Your Username',
      'ja': 'ユーザー名を決める',
    },
    'xo71oscj': {
      'en':
          'This will be your display name. You can\'t change it later, so choose wisely!',
      'ja': 'これがあなたの表示名になります。後から変更することはできませんので、慎重にお選びください。',
    },
    '0vmhitz2': {
      'en': 'Username',
      'ja': 'ユーザー名',
    },
    'z7mjc78e': {
      'en': '*',
      'ja': '*',
    },
    'bmrbg8gm': {
      'en': '@aikaiwa',
      'ja': '@あいかいわ',
    },
    'qpmh9e8u': {
      'en': 'You can use alphanumeric characters \"_\" and \"!\".',
      'ja': '英数字「_」と「!」が使用できます。',
    },
    'mej5gw8x': {
      'en': 'This username is already taken. Try another one.',
      'ja': 'このユーザー名は既に使用されています。別のユーザー名をお試しください。',
    },
    'y4f072ve': {
      'en': 'Username available',
      'ja': 'ユーザー名は使用可能です',
    },
    'x62h4fib': {
      'en': 'Create Account with Email',
      'ja': 'メールでアカウントを作成',
    },
    'zdxilx1y': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // createProfile
  {
    '1dwyinko': {
      'en': 'Create Profile',
      'ja': 'プロフィールを作成',
    },
    '5l94jipk': {
      'en': 'Full Name (in Kanji)',
      'ja': '氏名（漢字）',
    },
    'tye9ns2m': {
      'en': '*',
      'ja': '*',
    },
    '34y8pusk': {
      'en': 'Please enter your full name (in Kanji)',
      'ja': '氏名（漢字）を入力してください',
    },
    'm24bw6i5': {
      'en': 'Furinaga (phonetic spelling of full name in Katakana)',
      'ja': 'ふりなが（氏名のカタカナ表記）',
    },
    'tlqg8dpc': {
      'en': '*',
      'ja': '*',
    },
    'aj9x3719': {
      'en': 'Please enter your full name (Katakana)',
      'ja': '氏名（カタカナ）を入力してください',
    },
    'ydc0gmcn': {
      'en': 'Phone number (optional)',
      'ja': '電話番号（任意）',
    },
    'd8b3pvax': {
      'en': '+81 x xxxx xxxx',
      'ja': '+81 x xxxx xxxx',
    },
    'xdtzqxsh': {
      'en': 'You can change your registration information later',
      'ja': '登録情報は後から変更できます',
    },
    'gb4fzui3': {
      'en': 'Save',
      'ja': '保存',
    },
    'dywnroju': {
      'en': 'Please enter your full name (in Kanji) is required',
      'ja': '氏名（漢字）を入力してください。',
    },
    '7hpua7ek': {
      'en': 'Please choose an option from the dropdown',
      'ja': 'ドロップダウンからオプションを選択してください',
    },
    'v9w18ta8': {
      'en': 'Please enter your full name (Katakana) is required',
      'ja': '氏名（カタカナ）を入力してください。必須です。',
    },
    'p71n5uu2': {
      'en': 'Please choose an option from the dropdown',
      'ja': 'ドロップダウンからオプションを選択してください',
    },
    'bvir6qo6': {
      'en': '+81 x xxxx xxxx is required',
      'ja': '+81 x xxxx xxxx が必要です',
    },
    'ultx04nc': {
      'en': 'Please choose an option from the dropdown',
      'ja': 'ドロップダウンからオプションを選択してください',
    },
    'mb3wcd4a': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // placementTest1
  {
    '429u5zwb': {
      'en': 'Yes I\'m ready!',
      'ja': 'はい、準備はできています！',
    },
    '8srpgbs8': {
      'en': 'Placement Test',
      'ja': 'プレースメントテスト',
    },
    'zlh55kd0': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // placementTest2
  {
    'rqt0t8qn': {
      'en': 'Placement Test',
      'ja': 'プレースメントテスト',
    },
    'o6x2ruvt': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // placementTest3
  {
    '0l4cjpjs': {
      'en': 'Placement Test',
      'ja': 'プレースメントテスト',
    },
    'k3gwfedd': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // placementTest4
  {
    'j4r2emyp': {
      'en': 'Placement Test',
      'ja': 'プレースメントテスト',
    },
    '94tsbljt': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // placementTest5
  {
    'rh1yap2l': {
      'en': 'Placement Test',
      'ja': 'プレースメントテスト',
    },
    'yl0jgyxw': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // placementTestResult
  {
    '65nxhnbh': {
      'en': 'Placement Test Results',
      'ja': 'プレースメントテストの結果',
    },
    '5bede1i8': {
      'en': 'Chapter 3',
      'ja': '第3章',
    },
    'timunrq3': {
      'en': 'Out and About',
      'ja': '外出',
    },
    'vbav7g8t': {
      'en': '10 Lessons',
      'ja': '10レッスン',
    },
    'zqz1tdgu': {
      'en': '3h 30m',
      'ja': '3時間30分',
    },
    'xrq9q8sh': {
      'en': '1500 XP',
      'ja': '1500XP',
    },
    'swmcznw8': {
      'en': 'A1 - Beginner',
      'ja': 'A1 - 初心者',
    },
    'pfri3fqs': {
      'en': 'Apply recommended chapter to my learning path',
      'ja': '推奨された章を学習パスに適用する',
    },
    'r0ti46by': {
      'en': 'Next',
      'ja': '次',
    },
    '7hrtx3h9': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // personalization
  {
    'ii8lble5': {
      'en': 'Personalization',
      'ja': 'パーソナライゼーション',
    },
    '1sd66hye': {
      'en': '1. What\'s your main reasons for learning English?',
      'ja': '1. 英語を学ぶ主な理由は何ですか?',
    },
    '2hbwemp5': {
      'en': 'You can choose more than 1',
      'ja': '1つ以上選択できます',
    },
    'cez8av9m': {
      'en': '🌸 Daily Conversation',
      'ja': '🌸 日常会話',
    },
    'qoqs0dl0': {
      'en': '💼  Work or business',
      'ja': '💼 仕事またはビジネス',
    },
    'z286bv9p': {
      'en': '✈️  Travel abroad',
      'ja': '✈️海外旅行',
    },
    '3xvp5x7e': {
      'en': '🤷 Just for fun!',
      'ja': '🤷 ただの楽しみのためです!',
    },
    '15wivaml': {
      'en': '2. Pick a teacher style that fits you best:',
      'ja': '2. 自分に合った講師のスタイルを選びましょう。',
    },
    '5o6uhghz': {
      'en': 'You can choose more than 1',
      'ja': '1つ以上選択できます',
    },
    'r3r4blru': {
      'en': '😄 Friendly & casual',
      'ja': '😄フレンドリーでカジュアル',
    },
    'l2hgmmg2': {
      'en': '🎓 Professional & focused',
      'ja': '🎓 プロフェッショナルで集中力のある',
    },
    'qxok06lq': {
      'en': '🌍 Fun & spontaneous',
      'ja': '🌍 楽しくて自発的',
    },
    'ii8ah350': {
      'en': '3. Let\'s set your Daily Goal',
      'ja': '3. 毎日の目標を設定しましょう',
    },
    'vkac40cf': {
      'en': 'Choose how much time you\'d like to spend learning each day',
      'ja': '毎日学習に費やす時間を選択してください',
    },
    'o4kydnek': {
      'en': '5 mins / day',
      'ja': '1日5分',
    },
    '8m7h1hwj': {
      'en': '10 mins / day',
      'ja': '1日10分',
    },
    'if48qc98': {
      'en': '15 mins / day',
      'ja': '1日15分',
    },
    'n37axtd2': {
      'en': '20 mins / day',
      'ja': '1日20分',
    },
    '9t1qc6lx': {
      'en': 'Next',
      'ja': '次',
    },
    'c0jziy6s': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // home
  {
    '71yh8kxt': {
      'en': 'Hello!',
      'ja': 'こんにちは！',
    },
    '707obii0': {
      'en': '0 Days Streak',
      'ja': '0日連続',
    },
    'kw9tbw2y': {
      'en': 'Let\'s star your first streak today!',
      'ja': '今日、最初の連勝を始めましょう！',
    },
    'z3nxsg26': {
      'en': 'Daily Learning Goal',
      'ja': '毎日の学習目標',
    },
    'bskc0fqp': {
      'en': '0%',
      'ja': '0%',
    },
    'qbd3s87x': {
      'en': 'Chapter & Lessons',
      'ja': '章とレッスン',
    },
    '7n0he7hk': {
      'en': 'Total 24 chapters',
      'ja': '全24章',
    },
    'r9sdhrwq': {
      'en': 'View All',
      'ja': 'すべて表示',
    },
    '62vvy2go': {
      'en': 'Chapter 1',
      'ja': '第1章',
    },
    '3o8wclo0': {
      'en': 'Self Introduction',
      'ja': '自己紹介',
    },
    'yq4td45z': {
      'en': '10 Lessons',
      'ja': '10レッスン',
    },
    '9nzdvur0': {
      'en': '3h 30m',
      'ja': '3時間30分',
    },
    '3n7rsj75': {
      'en': 'Chapter 2',
      'ja': '第2章',
    },
    '64qhicpw': {
      'en': 'Talking about Yourself...',
      'ja': '自分自身について話します...',
    },
    'je8q4xvn': {
      'en': '10 Lessons',
      'ja': '10レッスン',
    },
    '4gpr6b6q': {
      'en': '3h 30m',
      'ja': '3時間30分',
    },
    '8tmkmaeb': {
      'en': 'Chapter 3',
      'ja': '第3章',
    },
    '7slnxfi4': {
      'en': 'Out and About',
      'ja': '外出',
    },
    'm67evf8h': {
      'en': '10 Lessons',
      'ja': '10レッスン',
    },
    'sfa3cvpp': {
      'en': '3h 30m',
      'ja': '3時間30分',
    },
    'a6w5jv1y': {
      'en': 'Your AI Teachers',
      'ja': 'あなたのAI教師',
    },
    'ts1qowvq': {
      'en': '3 personalities',
      'ja': '3つの個性',
    },
    '6edkwkgb': {
      'en': 'View All',
      'ja': 'すべて表示',
    },
    'k52aarhd': {
      'en': '0%',
      'ja': '0%',
    },
    'gmms3mq5': {
      'en': 'Sarah',
      'ja': 'サラ',
    },
    'p5mbb1e5': {
      'en': 'Daily Conversation',
      'ja': '日常会話',
    },
    'oi6ihuq7': {
      'en': '0%',
      'ja': '0%',
    },
    'q7r0wtzo': {
      'en': 'Michael',
      'ja': 'マイケル',
    },
    'qs72m5gp': {
      'en': 'Business',
      'ja': '仕事',
    },
    'gyhw2mp0': {
      'en': '0%',
      'ja': '0%',
    },
    'mwm2yurk': {
      'en': 'Emma',
      'ja': 'エマ',
    },
    'hwe4d7ao': {
      'en': 'Travel',
      'ja': '旅行',
    },
    'mu0l6916': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // login
  {
    'dtb3t3ho': {
      'en': 'Login to your account',
      'ja': 'アカウントにログイン',
    },
    'qkjmr9nw': {
      'en': 'New to Aikaiwa? ',
      'ja': '相会話は初めてですか？',
    },
    '8jp7yu7y': {
      'en': 'Create an account',
      'ja': 'アカウントを作成する',
    },
    'aj4x6i2m': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // loginEmail
  {
    '6a6im9zd': {
      'en': 'Log in with Email',
      'ja': 'メールでログイン',
    },
    '4cyyr024': {
      'en': 'Email Address',
      'ja': '電子メールアドレス',
    },
    'y4ku99s5': {
      'en': '*',
      'ja': '*',
    },
    'y29prr5o': {
      'en': 'Enter your email address',
      'ja': 'メールアドレスを入力してください',
    },
    'mamedupj': {
      'en': 'Password',
      'ja': 'パスワード',
    },
    'nzaos5lp': {
      'en': '*',
      'ja': '*',
    },
    'wrxnbr6q': {
      'en': 'Enter your password',
      'ja': 'パスワードを入力してください',
    },
    'wf7jpw8x': {
      'en': 'Forgot password?',
      'ja': 'パスワードをお忘れですか？',
    },
    'vr7lpy3r': {
      'en': 'Log in',
      'ja': 'ログイン',
    },
    'v0cgk3qz': {
      'en': 'Enter your email address is required',
      'ja': 'メールアドレスの入力は必須です',
    },
    'l51d3qb3': {
      'en': 'Please choose an option from the dropdown',
      'ja': 'ドロップダウンからオプションを選択してください',
    },
    'diqjlbz7': {
      'en': 'Enter your password is required',
      'ja': 'パスワードの入力が必要です',
    },
    'xqq5zt0o': {
      'en': 'Please choose an option from the dropdown',
      'ja': 'ドロップダウンからオプションを選択してください',
    },
    'o1dq0xum': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // resetPassEmail
  {
    '2jr954s6': {
      'en': 'Reset your password',
      'ja': 'パスワードをリセットする',
    },
    '20ol236j': {
      'en':
          'We\'ll send the reset link to your email. Tap it to return here and set a new password.',
      'ja': 'リセットリンクをメールアドレスに送信します。タップしてこのページに戻り、新しいパスワードを設定してください。',
    },
    '6s1ym1s9': {
      'en': 'Email Address',
      'ja': '電子メールアドレス',
    },
    'nut4sh9c': {
      'en': '*',
      'ja': '*',
    },
    'eb6k2tma': {
      'en': 'Enter your email address',
      'ja': 'メールアドレスを入力してください',
    },
    'jitgfk3d': {
      'en': 'Send Confirmation Email',
      'ja': '確認メールを送信',
    },
    'qaab3uth': {
      'en': 'Enter your email address is required',
      'ja': 'メールアドレスの入力は必須です',
    },
    'q9rr3k6f': {
      'en': 'Please choose an option from the dropdown',
      'ja': 'ドロップダウンからオプションを選択してください',
    },
    '7oq02ss2': {
      'en': 'Reset Password',
      'ja': 'パスワードをリセットする',
    },
    'tvol1flr': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // resetPassSet-not-used
  {
    'sj6oo7t0': {
      'en': 'Reset Password',
      'ja': 'パスワードをリセットする',
    },
    'hywgw7yn': {
      'en': 'New Password',
      'ja': '新しいパスワード',
    },
    'o7j57dia': {
      'en': '*',
      'ja': '*',
    },
    '993jw9jv': {
      'en': 'Enter your new password',
      'ja': '新しいパスワードを入力してください',
    },
    '7khm9a7d': {
      'en':
          '8 or more characters including half-width alphanumeric characters and symbols',
      'ja': '半角英数字および記号を含む8文字以上',
    },
    'p7fpjasi': {
      'en': 'Reset Password',
      'ja': 'パスワードをリセットする',
    },
    'xqup8ukh': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // onboardPage2
  {
    'hm2au6u5': {
      'en': 'Learn at Your Own Pace',
      'ja': '自分のペースで学ぶ',
    },
    'otr3rwln': {
      'en':
          'Follow structured chapters and lessons designed for your level. Progress step by step - no pressure, just progress',
      'ja':
          'あなたのレベルに合わせて設計された構造化された章とレッスンに従ってください。一歩一歩進んでください。プレッシャーを感じることなく、ただ前進するだけです。',
    },
    '8yets0al': {
      'en': 'Choose Your AI Teacher',
      'ja': 'AI教師を選ぶ',
    },
    'gkftm02f': {
      'en':
          'Pick your favourite teacher to guide you, or mix it up anytime. Each AI has a unique personality to match your learning style.',
      'ja':
          'お気に入りの講師を選んで指導を受けることも、いつでも講師を組み合わせられるのも魅力です。それぞれのAIは、あなたの学習スタイルに合わせて個性を発揮します。',
    },
    '025yd739': {
      'en': 'Stay Motivated with Achievements',
      'ja': '達成感でモチベーションを維持',
    },
    '6xw5nl8l': {
      'en':
          'Earn badges, track streaks, and celebrate every milestone. Learning feels more rewarding when you see your growth',
      'ja': 'バッジを獲得し、連続記録を記録し、すべてのマイルストーンを祝いましょう。自分の成長を実感することで、学習のやりがいが増します。',
    },
    'ifbyiby1': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // notification
  {
    '5e8vt30k': {
      'en': 'You have 0 unread notifications',
      'ja': '未読通知は0件です',
    },
    'vtf290o3': {
      'en': 'Search...',
      'ja': '検索...',
    },
    'lnajpehw': {
      'en': 'Notifications',
      'ja': '通知',
    },
    'mx59cqg0': {
      'en': 'Clear All',
      'ja': 'すべてクリア',
    },
    '5qxd320u': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // teachers
  {
    'fu2fsyek': {
      'en': 'Sarah',
      'ja': 'サラ',
    },
    'h6wvv676': {
      'en': '0%',
      'ja': '0%',
    },
    '8lu2icy2': {
      'en': 'Sarah',
      'ja': 'サラ',
    },
    'lk60mbg5': {
      'en': 'Daily Conversation',
      'ja': '日常会話',
    },
    '9xkecfbq': {
      'en': 'Chapters',
      'ja': '章',
    },
    '9x9ejd83': {
      'en': '0/6',
      'ja': '0/6',
    },
    'pbpvg44u': {
      'en': 'Lessons',
      'ja': '教訓',
    },
    'ksooavyi': {
      'en': '0/30',
      'ja': '0/30',
    },
    'htyst7ag': {
      'en': 'Total XP',
      'ja': '合計XP',
    },
    'k4i840wt': {
      'en': '0 XP',
      'ja': '0 XP',
    },
    '3720mthn': {
      'en': 'Chapters',
      'ja': '章',
    },
    'vli9sqnw': {
      'en': 'Statistic',
      'ja': '統計',
    },
    'vz6e35qk': {
      'en': 'Beginner friendly',
      'ja': '初心者向け',
    },
    'wxh113im': {
      'en': '100%',
      'ja': '100%',
    },
    'gsq3oisg': {
      'en': 'Conversation focus',
      'ja': '会話の焦点',
    },
    'te4ixpqx': {
      'en': '90%',
      'ja': '90%',
    },
    'q5eafs8m': {
      'en': 'Structure & Grammar',
      'ja': '構造と文法',
    },
    '7bf8n7tf': {
      'en': '70%',
      'ja': '70%',
    },
    'zv0z2qib': {
      'en': 'Summary',
      'ja': 'まとめ',
    },
    'ngo2bz9q': {
      'en':
          'A kind and patient teacher who helps you ease into English through casual conversations. Great for beginners who want to build confidence at their own pace.',
      'ja':
          '親切で忍耐強い講師が、カジュアルな会話を通して、英語に慣れ親しむお手伝いをします。自分のペースで自信をつけたい初心者の方に最適です。',
    },
    'qx76losz': {
      'en': 'Michael',
      'ja': 'マイケル',
    },
    '47umiazl': {
      'en': '0%',
      'ja': '0%',
    },
    '9dv25kby': {
      'en': 'Michael',
      'ja': 'マイケル',
    },
    'yavj254u': {
      'en': 'Business',
      'ja': '仕事',
    },
    'ho169s96': {
      'en': 'Chapters',
      'ja': '章',
    },
    'vblnmhkm': {
      'en': '0/6',
      'ja': '0/6',
    },
    'qx2ez68s': {
      'en': 'Lessons',
      'ja': '教訓',
    },
    's6ysv4o8': {
      'en': '0/30',
      'ja': '0/30',
    },
    '2hpzt78w': {
      'en': 'Total XP',
      'ja': '合計XP',
    },
    '8ukxvhlu': {
      'en': '0 XP',
      'ja': '0 XP',
    },
    'wk8cb5i2': {
      'en': 'Chapters',
      'ja': '章',
    },
    'gn63ff6i': {
      'en': 'Statistic',
      'ja': '統計',
    },
    'e7hqrgv6': {
      'en': 'Beginner friendly',
      'ja': '初心者向け',
    },
    'ji6gnfay': {
      'en': '80%',
      'ja': '80%',
    },
    '5764xed4': {
      'en': 'Conversation focus',
      'ja': '会話の焦点',
    },
    '73zln1qe': {
      'en': '60%',
      'ja': '60%',
    },
    '901eetjc': {
      'en': 'Structure & Grammar',
      'ja': '構造と文法',
    },
    'qlmwmyuk': {
      'en': '100%',
      'ja': '100%',
    },
    '8pwh1kr0': {
      'en': 'Summary',
      'ja': 'まとめ',
    },
    '9r6gv5o0': {
      'en':
          'Michael is structured, professional, and goal-driven. Ideal for learners who want clear explanations and real progress, especially for work or formal settings.',
      'ja':
          'マイケルは体系的でプロフェッショナル、そして目標志向です。特に仕事やフォーマルな場で、明確な説明と確かな進歩を求める学習者に最適です。',
    },
    'm4b4enx6': {
      'en': 'Emma',
      'ja': 'エマ',
    },
    'szb2v389': {
      'en': '0%',
      'ja': '0%',
    },
    '89a6mjdw': {
      'en': 'Emma',
      'ja': 'エマ',
    },
    'icc4kiu4': {
      'en': 'Travel',
      'ja': '旅行',
    },
    'mwwt03zc': {
      'en': 'Chapters',
      'ja': '章',
    },
    'y935woe8': {
      'en': '0/6',
      'ja': '0/6',
    },
    'vnv0e2v9': {
      'en': 'Lessons',
      'ja': '教訓',
    },
    '6argdf80': {
      'en': '0/30',
      'ja': '0/30',
    },
    'ssdhua0s': {
      'en': 'Total XP',
      'ja': '合計XP',
    },
    '39v2ju0j': {
      'en': '0 XP',
      'ja': '0 XP',
    },
    'gy64gkma': {
      'en': 'Chapters',
      'ja': '章',
    },
    'mobnwzh5': {
      'en': 'Statistic',
      'ja': '統計',
    },
    'r9fpuawd': {
      'en': 'Beginner friendly',
      'ja': '初心者向け',
    },
    'arjqs0vv': {
      'en': '90%',
      'ja': '90%',
    },
    'zej5f9o8': {
      'en': 'Conversation focus',
      'ja': '会話の焦点',
    },
    '2gq7gpbu': {
      'en': '100%',
      'ja': '100%',
    },
    'ns3zerx3': {
      'en': 'Structure & Grammar',
      'ja': '構造と文法',
    },
    '0h53rtd3': {
      'en': '60%',
      'ja': '60%',
    },
    'szh8r6ri': {
      'en': 'Summary',
      'ja': 'まとめ',
    },
    '5ukdofkj': {
      'en':
          'Emma brings fun, energy, and travel-themed lessons. She\'s spontaneous and upbeat-perfect if you like learning through exciting, real-life situations.',
      'ja':
          'エマは、楽しくエネルギッシュな、旅行をテーマにしたレッスンを提供しています。彼女は自発的で明るいので、刺激的でリアルなシチュエーションを通して学ぶのが好きな方にぴったりです。',
    },
    'vlxwnr2o': {
      'en': 'AI Teachers',
      'ja': 'AI教師',
    },
    'iphs83dq': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // chapterMain
  {
    '7wpe1vk3': {
      'en': 'Search...',
      'ja': '検索...',
    },
    '2kg7sbmy': {
      'en': 'Chapter 1',
      'ja': '第1章',
    },
    '38i5rrr0': {
      'en': 'Self Introduction',
      'ja': '自己紹介',
    },
    'mwj5tlq8': {
      'en': '10 Lessons',
      'ja': '10レッスン',
    },
    'djxklt76': {
      'en': '3h 30m',
      'ja': '3時間30分',
    },
    'y2rellrv': {
      'en': '1500 XP',
      'ja': '1500XP',
    },
    'pbho4htf': {
      'en': 'A1 - Beginner',
      'ja': 'A1 - 初心者',
    },
    '9gmryv1m': {
      'en': 'Chapter 2',
      'ja': '第2章',
    },
    'ndym1oxr': {
      'en': 'Talking about Yourself and Others',
      'ja': '自分自身と他人について話す',
    },
    '7kot9lm6': {
      'en': '10 Lessons',
      'ja': '10レッスン',
    },
    '5m17s8ao': {
      'en': '3h 30m',
      'ja': '3時間30分',
    },
    'itp26w2k': {
      'en': '1500 XP',
      'ja': '1500XP',
    },
    'i1s1axc2': {
      'en': 'A1 - Beginner',
      'ja': 'A1 - 初心者',
    },
    'gj0wtl7d': {
      'en': 'Chapter 3',
      'ja': '第3章',
    },
    '7v9pwnvb': {
      'en': 'Out and About',
      'ja': '外出',
    },
    'plb995pq': {
      'en': '10 Lessons',
      'ja': '10レッスン',
    },
    'f6zr7bvi': {
      'en': '3h 30m',
      'ja': '3時間30分',
    },
    'q5gxzb44': {
      'en': '1500 XP',
      'ja': '1500XP',
    },
    '625e8q1x': {
      'en': 'A1 - Beginner',
      'ja': 'A1 - 初心者',
    },
    'l6kfleib': {
      'en': 'What\'s Next?',
      'ja': '次は何?',
    },
    'ltcinokk': {
      'en': 'Next Chapter Preview',
      'ja': '次章のプレビュー',
    },
    'laetvt5k': {
      'en': 'Chapter 4',
      'ja': '第4章',
    },
    'ytexusrk': {
      'en': 'Asking for Help',
      'ja': '助けを求める',
    },
    'ft1ox37h': {
      'en': 'What You\'ll Learn:',
      'ja': '学習内容:',
    },
    '6nntl4yf': {
      'en': 'Start and sustain casual conversations',
      'ja': 'カジュアルな会話を開始し、維持する',
    },
    'zu8er4su': {
      'en': 'Express opinions politely',
      'ja': '丁寧に意見を述べる',
    },
    '2yniim04': {
      'en': 'Understand common social cues',
      'ja': '一般的な社会的合図を理解する',
    },
    'dugg1yxa': {
      'en': 'Jump Here?',
      'ja': 'ここにジャンプしますか?',
    },
    '2ufhqpu7': {
      'en': 'Chapters and Lessons',
      'ja': '章とレッスン',
    },
    'mlo63uvm': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // filterNotification
  {
    'q1tjfeji': {
      'en': 'Filter',
      'ja': 'フィルター',
    },
    '51jvgysp': {
      'en': 'Sort by',
      'ja': '並べ替え',
    },
    'rgu0jbcy': {
      'en': 'Newest First',
      'ja': '新着順',
    },
    'ewdhntxm': {
      'en': 'Oldest First',
      'ja': '古い順',
    },
    'o2iwfnza': {
      'en': 'Category',
      'ja': 'カテゴリ',
    },
    'qo7me6r3': {
      'en': 'All',
      'ja': '全て',
    },
    'i4axpsvk': {
      'en': 'Learning Progress',
      'ja': '学習の進捗',
    },
    '4h3fvr57': {
      'en': 'Reminders',
      'ja': 'リマインダー',
    },
    'brfebvf7': {
      'en': 'Achievements',
      'ja': '実績',
    },
    'znhx1lee': {
      'en': 'System Notices',
      'ja': 'システム通知',
    },
    'bjaca2tz': {
      'en': 'Status',
      'ja': '状態',
    },
    '4apphxqd': {
      'en': 'All',
      'ja': '全て',
    },
    'f1h4zskt': {
      'en': 'Unread',
      'ja': '未読',
    },
    'ht2wjakt': {
      'en': 'Read',
      'ja': '読む',
    },
    'hjkcssas': {
      'en': 'Reset',
      'ja': 'リセット',
    },
    'l2s9a5c9': {
      'en': 'Apply Filter',
      'ja': 'フィルターを適用',
    },
    'jofni8py': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // createAccount
  {
    'jwzh8c7p': {
      'en': 'Create an account',
      'ja': 'アカウントを作成する',
    },
    '7j9t4kyu': {
      'en': 'Already have an account? ',
      'ja': 'すでにアカウントをお持ちですか?',
    },
    '5ag7d64h': {
      'en': 'Log in',
      'ja': 'ログイン',
    },
    'zv8rjbnc': {
      'en': 'By continuing, you agree to use',
      'ja': '続行すると、',
    },
    'cjjj2blc': {
      'en': ' Aikaiwa',
      'ja': '相会話',
    },
    '756k7wze': {
      'en': ', agree to our',
      'ja': '、当社の',
    },
    'bt2hr6za': {
      'en': ' Terms of Use',
      'ja': '',
    },
    'vcqdw81s': {
      'en': ' and',
      'ja': '',
    },
    '5esf2rot': {
      'en': ' Privacy Policy',
      'ja': '',
    },
    'fm9vhqib': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // profile
  {
    'o9dn5391': {
      'en': 'display',
      'ja': '画面',
    },
    'xr7q0ljf': {
      'en': 'Leaderboard',
      'ja': 'リーダーボード',
    },
    'hh5z8rc5': {
      'en': 'Settings',
      'ja': '設定',
    },
    '7377jptq': {
      'en': 'Level',
      'ja': 'レベル',
    },
    'lw3rss41': {
      'en': '',
      'ja': '',
    },
    '97a0bugz': {
      'en': '0%',
      'ja': '0%',
    },
    'e5wncfg1': {
      'en': '0/1500',
      'ja': '0/1500',
    },
    'j17c4aj7': {
      'en': 'XP',
      'ja': 'XP',
    },
    'ieupssrt': {
      'en': '0',
      'ja': '0',
    },
    'r83y3sty': {
      'en': 'days streak',
      'ja': '日数連続',
    },
    'yk1nckff': {
      'en': '0',
      'ja': '0',
    },
    'grmxx9ad': {
      'en': 'Badges',
      'ja': 'バッジ',
    },
    '642jsg61': {
      'en': '0',
      'ja': '0',
    },
    'owsm1yfo': {
      'en': 'Lessons',
      'ja': '教訓',
    },
    'gob07zwm': {
      'en': '0',
      'ja': '0',
    },
    'u493g27y': {
      'en': 'Time spent',
      'ja': '費やした時間',
    },
    '9r7ce6q7': {
      'en': 'Profile',
      'ja': 'プロフィール',
    },
  },
  // aikaiwa
  {
    'kzlb92pb': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // accountInformation
  {
    '8ga7w36e': {
      'en': 'Email Address',
      'ja': '電子メールアドレス',
    },
    'azejlgti': {
      'en': 'Email Address',
      'ja': '電子メールアドレス',
    },
    'ajvmbzao': {
      'en': 'LINE',
      'ja': 'ライン',
    },
    'ygqw7mmv': {
      'en': 'Connect to Line',
      'ja': 'ラインに接続',
    },
    'jmr0dd2u': {
      'en': 'Google',
      'ja': 'グーグル',
    },
    'tu5cchgr': {
      'en': 'Connect to Google',
      'ja': 'Googleに接続',
    },
    'fewum32s': {
      'en': 'Account Information',
      'ja': 'アカウント情報',
    },
    'j2zqkxoq': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // notificationSetting
  {
    '3iiqsnte': {
      'en': 'Turn off all notifications',
      'ja': 'すべての通知をオフにする',
    },
    'cs3yee7y': {
      'en': 'Notification Settings',
      'ja': '通知設定',
    },
    '0f93580d': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // changePassword
  {
    'quj43e26': {
      'en': 'Change Password',
      'ja': 'パスワードを変更する',
    },
    '7daxljb2': {
      'en': 'Current Password',
      'ja': '現在のパスワード',
    },
    'ftoj9y5x': {
      'en': '*',
      'ja': '*',
    },
    'uef53z3y': {
      'en': 'Enter your current password',
      'ja': '現在のパスワードを入力してください',
    },
    'vl89wm4r': {
      'en': 'New Password',
      'ja': '新しいパスワード',
    },
    'frhaqhhv': {
      'en': '*',
      'ja': '*',
    },
    'ejvi9yp5': {
      'en': 'Enter your new password',
      'ja': '新しいパスワードを入力してください',
    },
    'dl13teq7': {
      'en':
          '8 or more characters including half-width alphanumeric characters and symbols',
      'ja': '半角英数字および記号を含む8文字以上',
    },
    'pmyyqwok': {
      'en': 'Confirm New Password',
      'ja': '新しいパスワードの確認',
    },
    'ji7eeiae': {
      'en': '*',
      'ja': '*',
    },
    'vwj69yca': {
      'en': 'Confirm your new password',
      'ja': '新しいパスワードを確認してください',
    },
    'cwle9qlo': {
      'en': 'Save Changes',
      'ja': '変更を保存',
    },
    '6f97rq6p': {
      'en': 'Enter your current password is required',
      'ja': '現在のパスワードを入力してください',
    },
    'kxbj0p7e': {
      'en': 'Please choose an option from the dropdown',
      'ja': 'ドロップダウンからオプションを選択してください',
    },
    'u0qaew3o': {
      'en': 'Enter your new password is required',
      'ja': '新しいパスワードを入力してください',
    },
    'hkqfrzeh': {
      'en': 'Please choose an option from the dropdown',
      'ja': 'ドロップダウンからオプションを選択してください',
    },
    '6o4jviu1': {
      'en': 'Confirm your new password is required',
      'ja': '新しいパスワードの確認が必要です',
    },
    '5g7i9gw2': {
      'en': 'Please choose an option from the dropdown',
      'ja': 'ドロップダウンからオプションを選択してください',
    },
    '9us4x99x': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // sarah-not-used
  {
    'c7wnvr0x': {
      'en': 'AI Teachers',
      'ja': 'AI教師',
    },
    '5pb55bhx': {
      'en': 'Sarah',
      'ja': 'サラ',
    },
    '12za169b': {
      'en': '0%',
      'ja': '0%',
    },
    'vedpad71': {
      'en': 'Sarah',
      'ja': 'サラ',
    },
    'o1ig52zn': {
      'en': 'Daily Conversation',
      'ja': '日常会話',
    },
    '6ee0x7qz': {
      'en': 'Chapters',
      'ja': '章',
    },
    'mi1rh56o': {
      'en': '0/6',
      'ja': '0/6',
    },
    '5jsoohm1': {
      'en': 'Lessons',
      'ja': '教訓',
    },
    'a7un1ih1': {
      'en': '0/30',
      'ja': '0/30',
    },
    '4yajawt2': {
      'en': 'Total XP',
      'ja': '合計XP',
    },
    'xohzf6ly': {
      'en': '0 XP',
      'ja': '0 XP',
    },
    '88dhwtmx': {
      'en': 'Chapters',
      'ja': '章',
    },
    'rwzvy6q1': {
      'en': 'Statistic',
      'ja': '統計',
    },
    'vf5bdvz7': {
      'en': 'Beginner friendly',
      'ja': '初心者向け',
    },
    'yovzdlkb': {
      'en': '0%',
      'ja': '0%',
    },
    '9vugvj2z': {
      'en': 'Conversation focus',
      'ja': '会話の焦点',
    },
    'fv46iex4': {
      'en': '0%',
      'ja': '0%',
    },
    '2ybnxqgg': {
      'en': 'Structure & Grammar',
      'ja': '構造と文法',
    },
    'adm16b46': {
      'en': '0%',
      'ja': '0%',
    },
    'vt8m4r4b': {
      'en': 'Summary',
      'ja': 'まとめ',
    },
    'gtir2kh8': {
      'en':
          'A kind and patient teacher who helps you ease into English through casual conversations. Great for beginners who want to build confidence at their own pace.',
      'ja':
          '親切で忍耐強い講師が、カジュアルな会話を通して、英語に慣れ親しむお手伝いをします。自分のペースで自信をつけたい初心者の方に最適です。',
    },
    'csvi6knb': {
      'en': 'Michael',
      'ja': 'マイケル',
    },
    '7fxa85df': {
      'en': '0%',
      'ja': '0%',
    },
    'bq6r1e4a': {
      'en': 'Michael',
      'ja': 'マイケル',
    },
    '08co0vqv': {
      'en': 'Business',
      'ja': '仕事',
    },
    'zmvn88ek': {
      'en': 'Chapters',
      'ja': '章',
    },
    'fq8tjtnf': {
      'en': '0/6',
      'ja': '0/6',
    },
    'sp838noz': {
      'en': 'Lessons',
      'ja': '教訓',
    },
    'l13s37ih': {
      'en': '0/30',
      'ja': '0/30',
    },
    '3f2q1oe2': {
      'en': 'Total XP',
      'ja': '合計XP',
    },
    'g8lud9m8': {
      'en': '0 XP',
      'ja': '0 XP',
    },
    'mxfrnr1t': {
      'en': 'Chapters',
      'ja': '章',
    },
    '5nj9i65z': {
      'en': 'Statistic',
      'ja': '統計',
    },
    'c8zpces2': {
      'en': 'Beginner friendly',
      'ja': '初心者向け',
    },
    'c1yeigc1': {
      'en': '0%',
      'ja': '0%',
    },
    'e06ihoxd': {
      'en': 'Conversation focus',
      'ja': '会話の焦点',
    },
    'ys3aoa0t': {
      'en': '0%',
      'ja': '0%',
    },
    'sg7n10u8': {
      'en': 'Structure & Grammar',
      'ja': '構造と文法',
    },
    'jsos1i2n': {
      'en': '0%',
      'ja': '0%',
    },
    'aekawx62': {
      'en': 'Summary',
      'ja': 'まとめ',
    },
    'w0bqcfc6': {
      'en':
          'Michael is structured, professional, and goal-driven. Ideal for learners who want clear explanations and real progress, especially for work or formal settings.',
      'ja':
          'マイケルは体系的でプロフェッショナル、そして目標志向です。特に仕事やフォーマルな場で、明確な説明と確かな進歩を求める学習者に最適です。',
    },
    '3vu85sny': {
      'en': 'Emma',
      'ja': 'エマ',
    },
    'k9t88eni': {
      'en': '0%',
      'ja': '0%',
    },
    'ni8ohvj8': {
      'en': 'Emma',
      'ja': 'エマ',
    },
    'y720dnf5': {
      'en': 'Travel',
      'ja': '旅行',
    },
    'wtdd1b0s': {
      'en': 'Chapters',
      'ja': '章',
    },
    'hg3zbjd6': {
      'en': '0/6',
      'ja': '0/6',
    },
    '6aihtb1p': {
      'en': 'Lessons',
      'ja': '教訓',
    },
    '8jq2zlju': {
      'en': '0/30',
      'ja': '0/30',
    },
    'j9n992d9': {
      'en': 'Total XP',
      'ja': '合計XP',
    },
    '7ys1fur3': {
      'en': '0 XP',
      'ja': '0 XP',
    },
    'hjuvdag5': {
      'en': 'Chapters',
      'ja': '章',
    },
    'io9k9c4h': {
      'en': 'Statistic',
      'ja': '統計',
    },
    'ueruh26e': {
      'en': 'Beginner friendly',
      'ja': '初心者向け',
    },
    '9b4pdg5j': {
      'en': '0%',
      'ja': '0%',
    },
    'ad0nzcdp': {
      'en': 'Conversation focus',
      'ja': '会話の焦点',
    },
    'wykdtekf': {
      'en': '0%',
      'ja': '0%',
    },
    'ap36ckb0': {
      'en': 'Structure & Grammar',
      'ja': '構造と文法',
    },
    'wrwcpljl': {
      'en': '0%',
      'ja': '0%',
    },
    'xthhqt88': {
      'en': 'Summary',
      'ja': 'まとめ',
    },
    'sf9aeexf': {
      'en':
          'Emma brings fun, energy, and travel-themed lessons. She\'s spontaneous and upbeat-perfect if you like learning through exciting, real-life situations.',
      'ja':
          'エマは、楽しくエネルギッシュな、旅行をテーマにしたレッスンを提供しています。彼女は自発的で明るいので、刺激的でリアルなシチュエーションを通して学ぶのが好きな方にぴったりです。',
    },
    'z00azvjb': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // michael-not-used
  {
    'avmlj34h': {
      'en': 'AI Teachers',
      'ja': 'AI教師',
    },
    'jwkgdaae': {
      'en': 'Sarah',
      'ja': 'サラ',
    },
    'i5a13l92': {
      'en': '0%',
      'ja': '0%',
    },
    'hjan6go0': {
      'en': 'Sarah',
      'ja': 'サラ',
    },
    'sj9djzz9': {
      'en': 'Daily Conversation',
      'ja': '日常会話',
    },
    'd6qve9p8': {
      'en': 'Chapters',
      'ja': '章',
    },
    'mjg9dg4e': {
      'en': '0/6',
      'ja': '0/6',
    },
    'tp2wsr8c': {
      'en': 'Lessons',
      'ja': '教訓',
    },
    'iz9gs6c5': {
      'en': '0/30',
      'ja': '0/30',
    },
    'emq8i8vo': {
      'en': 'Total XP',
      'ja': '合計XP',
    },
    '5xtpbze0': {
      'en': '0 XP',
      'ja': '0 XP',
    },
    'u9h9v6c9': {
      'en': 'Chapters',
      'ja': '章',
    },
    'pt4h53mm': {
      'en': 'Statistic',
      'ja': '統計',
    },
    '3njr9wqc': {
      'en': 'Beginner friendly',
      'ja': '初心者向け',
    },
    'utd5g5mt': {
      'en': '0%',
      'ja': '0%',
    },
    'mwu0cgiw': {
      'en': 'Conversation focus',
      'ja': '会話の焦点',
    },
    'g001p60d': {
      'en': '0%',
      'ja': '0%',
    },
    '5fmwv7yf': {
      'en': 'Structure & Grammar',
      'ja': '構造と文法',
    },
    'wvj7cy15': {
      'en': '0%',
      'ja': '0%',
    },
    '1e1inerw': {
      'en': 'Summary',
      'ja': 'まとめ',
    },
    'ytrtnmwm': {
      'en':
          'A kind and patient teacher who helps you ease into English through casual conversations. Great for beginners who want to build confidence at their own pace.',
      'ja':
          '親切で忍耐強い講師が、カジュアルな会話を通して、英語に慣れ親しむお手伝いをします。自分のペースで自信をつけたい初心者の方に最適です。',
    },
    'utpwdfv2': {
      'en': 'Michael',
      'ja': 'マイケル',
    },
    '6iiqhvv8': {
      'en': '0%',
      'ja': '0%',
    },
    'az4dncua': {
      'en': 'Michael',
      'ja': 'マイケル',
    },
    'uq7hiis2': {
      'en': 'Business',
      'ja': '仕事',
    },
    'ks3r1nav': {
      'en': 'Chapters',
      'ja': '章',
    },
    '2frd60tx': {
      'en': '0/6',
      'ja': '0/6',
    },
    '7r1r0hbq': {
      'en': 'Lessons',
      'ja': '教訓',
    },
    '81ko8vjw': {
      'en': '0/30',
      'ja': '0/30',
    },
    'eywnqb3l': {
      'en': 'Total XP',
      'ja': '合計XP',
    },
    'svpc6x66': {
      'en': '0 XP',
      'ja': '0 XP',
    },
    'edudi4cn': {
      'en': 'Chapters',
      'ja': '章',
    },
    'y9b7c7ij': {
      'en': 'Statistic',
      'ja': '統計',
    },
    '9tcoyl9q': {
      'en': 'Beginner friendly',
      'ja': '初心者向け',
    },
    '3o7ltk72': {
      'en': '0%',
      'ja': '0%',
    },
    'h51xyha7': {
      'en': 'Conversation focus',
      'ja': '会話の焦点',
    },
    'gv9bavii': {
      'en': '0%',
      'ja': '0%',
    },
    'qw4exugt': {
      'en': 'Structure & Grammar',
      'ja': '構造と文法',
    },
    'apsx3g9g': {
      'en': '0%',
      'ja': '0%',
    },
    '7hsekuhs': {
      'en': 'Summary',
      'ja': 'まとめ',
    },
    'ow16kaf2': {
      'en':
          'Michael is structured, professional, and goal-driven. Ideal for learners who want clear explanations and real progress, especially for work or formal settings.',
      'ja':
          'マイケルは体系的でプロフェッショナル、そして目標志向です。特に仕事やフォーマルな場で、明確な説明と確かな進歩を求める学習者に最適です。',
    },
    '4ri47sd4': {
      'en': 'Emma',
      'ja': 'エマ',
    },
    'jyi9j3ln': {
      'en': '0%',
      'ja': '0%',
    },
    'kacar99v': {
      'en': 'Emma',
      'ja': 'エマ',
    },
    'oxsl15bd': {
      'en': 'Travel',
      'ja': '旅行',
    },
    'n7g2rxkp': {
      'en': 'Chapters',
      'ja': '章',
    },
    'f4kaqdk1': {
      'en': '0/6',
      'ja': '0/6',
    },
    '91gfst4v': {
      'en': 'Lessons',
      'ja': '教訓',
    },
    'qges8ciz': {
      'en': '0/30',
      'ja': '0/30',
    },
    '5fhr0oyj': {
      'en': 'Total XP',
      'ja': '合計XP',
    },
    'ctho31zt': {
      'en': '0 XP',
      'ja': '0 XP',
    },
    '0n1ys91g': {
      'en': 'Chapters',
      'ja': '章',
    },
    '9r57zj6m': {
      'en': 'Statistic',
      'ja': '統計',
    },
    'a79m9bhc': {
      'en': 'Beginner friendly',
      'ja': '初心者向け',
    },
    'l3qeynh3': {
      'en': '0%',
      'ja': '0%',
    },
    'fdofpt8n': {
      'en': 'Conversation focus',
      'ja': '会話の焦点',
    },
    'mkk2dbk7': {
      'en': '0%',
      'ja': '0%',
    },
    'yr1w4qvg': {
      'en': 'Structure & Grammar',
      'ja': '構造と文法',
    },
    'erbifnzz': {
      'en': '0%',
      'ja': '0%',
    },
    'a3ruq2ex': {
      'en': 'Summary',
      'ja': 'まとめ',
    },
    'xi15cnqc': {
      'en':
          'Emma brings fun, energy, and travel-themed lessons. She\'s spontaneous and upbeat-perfect if you like learning through exciting, real-life situations.',
      'ja':
          'エマは、楽しくエネルギッシュな、旅行をテーマにしたレッスンを提供しています。彼女は自発的で明るいので、刺激的でリアルなシチュエーションを通して学ぶのが好きな方にぴったりです。',
    },
    's60ifdbm': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // emma-not-used
  {
    'jfun6klx': {
      'en': 'AI Teachers',
      'ja': 'AI教師',
    },
    'hxlp7hy7': {
      'en': 'Sarah',
      'ja': 'サラ',
    },
    't4q8i0c5': {
      'en': '0%',
      'ja': '0%',
    },
    'a10qj473': {
      'en': 'Sarah',
      'ja': 'サラ',
    },
    'aiyvm7oh': {
      'en': 'Daily Conversation',
      'ja': '日常会話',
    },
    'uj4kzw6a': {
      'en': 'Chapters',
      'ja': '章',
    },
    '145c83wp': {
      'en': '0/6',
      'ja': '0/6',
    },
    'e65fmcvd': {
      'en': 'Lessons',
      'ja': '教訓',
    },
    'wof6n4k0': {
      'en': '0/30',
      'ja': '0/30',
    },
    '8wm9myhp': {
      'en': 'Total XP',
      'ja': '合計XP',
    },
    'pvpw1d8y': {
      'en': '0 XP',
      'ja': '0 XP',
    },
    '0uewr2jc': {
      'en': 'Chapters',
      'ja': '章',
    },
    'tzzccxlb': {
      'en': 'Statistic',
      'ja': '統計',
    },
    '9capir27': {
      'en': 'Beginner friendly',
      'ja': '初心者向け',
    },
    'bt0oa6fg': {
      'en': '0%',
      'ja': '0%',
    },
    'wo4ewxma': {
      'en': 'Conversation focus',
      'ja': '会話の焦点',
    },
    'qfvjxvsv': {
      'en': '0%',
      'ja': '0%',
    },
    'pf5p3q26': {
      'en': 'Structure & Grammar',
      'ja': '構造と文法',
    },
    'kxzcljpw': {
      'en': '0%',
      'ja': '0%',
    },
    'by707ka2': {
      'en': 'Summary',
      'ja': 'まとめ',
    },
    'yw0r6y5w': {
      'en':
          'A kind and patient teacher who helps you ease into English through casual conversations. Great for beginners who want to build confidence at their own pace.',
      'ja':
          '親切で忍耐強い講師が、カジュアルな会話を通して、英語に慣れ親しむお手伝いをします。自分のペースで自信をつけたい初心者の方に最適です。',
    },
    '4flwj8l3': {
      'en': '🧬 Personality',
      'ja': '🧬 性格',
    },
    'fzxe7vpk': {
      'en':
          'A kind and patient teacher who helps you ease into English through casual conversations. Great for beginners who want to build confidence at their own pace.',
      'ja':
          '親切で忍耐強い講師が、カジュアルな会話を通して、英語に慣れ親しむお手伝いをします。自分のペースで自信をつけたい初心者の方に最適です。',
    },
    'tv8sbo3t': {
      'en': '🧑‍🏫 Teaching Style',
      'ja': '🧑‍🏫 指導スタイル',
    },
    'hasz5nal': {
      'en':
          'Emma focuses on real-life travel scenarios and casual conversations. She’ll guide you through airports, cafes, and street markets, helping you gain confidence through repetition, expressions, and quick practical phrases.',
      'ja':
          'エマは、実際の旅行のシナリオとカジュアルな会話に焦点を当てています。空港、カフェ、ストリートマーケットなどでの会話をガイドし、繰り返し練習や表現、そして実用的なフレーズを通して自信をつけていきます。',
    },
    'b8wf3p71': {
      'en': '🌟 Strengths',
      'ja': '🌟 強み',
    },
    'xqkd6dkf': {
      'en':
          '• Travel English and survival phrases\n• Roleplay in real-life settings\n• Engaging and spontaneous conversations',
      'ja': '• 旅行英語とサバイバルフレーズ\n• 実際の場面でのロールプレイ\n• 魅力的で自然な会話',
    },
    'vnvn96m4': {
      'en': '🎯 Best For',
      'ja': '🎯 最適な用途',
    },
    'm25mfhe5': {
      'en':
          'Learners who want to speak more naturally in travel situations and enjoy lively, playful lessons that explore culture and context.',
      'ja': '旅行の状況でより自然に会話し、文化や背景を探る活発で楽しいレッスンを楽しみたい学習者。',
    },
    '3opa41ur': {
      'en': '🎤 Voice Style',
      'ja': '🎤 声のスタイル',
    },
    '7myf5j96': {
      'en':
          'Energetic, expressive, and friendly—like your fun travel buddy who’s always ready to explore with you.',
      'ja': '活発で、表現力豊かで、フレンドリー。いつでも一緒に探検する楽しい旅行仲間のようです。',
    },
    'us1e9g5h': {
      'en': '💡 Fun Fact',
      'ja': '💡おもしろ事実',
    },
    'xyykqobm': {
      'en':
          'Emma loves teaching through storytelling and always finds a way to sneak in local cultural tips from around the world.',
      'ja': 'エマは物語を通して教えることが大好きで、世界中の地元の文化的なヒントをこっそり伝える方法を常に見つけています。',
    },
    'bqikdx9y': {
      'en': 'Michael',
      'ja': 'マイケル',
    },
    'odphdytg': {
      'en': '0%',
      'ja': '0%',
    },
    'vacc25n7': {
      'en': 'Michael',
      'ja': 'マイケル',
    },
    'rapytrdj': {
      'en': 'Business',
      'ja': '仕事',
    },
    'mj62100z': {
      'en': 'Chapters',
      'ja': '章',
    },
    'la89elaf': {
      'en': '0/6',
      'ja': '0/6',
    },
    '4ztm1td2': {
      'en': 'Lessons',
      'ja': '教訓',
    },
    '4ezfvy4r': {
      'en': '0/30',
      'ja': '0/30',
    },
    'm9ao8kt7': {
      'en': 'Total XP',
      'ja': '合計XP',
    },
    'h23plaxu': {
      'en': '0 XP',
      'ja': '0 XP',
    },
    'ajbt0c4z': {
      'en': 'Chapters',
      'ja': '章',
    },
    'jpf50uqs': {
      'en': 'Statistic',
      'ja': '統計',
    },
    '4p47m71y': {
      'en': 'Beginner friendly',
      'ja': '初心者向け',
    },
    'gze5945l': {
      'en': '0%',
      'ja': '0%',
    },
    'egphl2b5': {
      'en': 'Conversation focus',
      'ja': '会話の焦点',
    },
    'k7msheso': {
      'en': '0%',
      'ja': '0%',
    },
    'll560dfe': {
      'en': 'Structure & Grammar',
      'ja': '構造と文法',
    },
    'bs7s61uu': {
      'en': '0%',
      'ja': '0%',
    },
    'gxf3cuvx': {
      'en': 'Summary',
      'ja': 'まとめ',
    },
    '88mimhtl': {
      'en':
          'Michael is structured, professional, and goal-driven. Ideal for learners who want clear explanations and real progress, especially for work or formal settings.',
      'ja':
          'マイケルは体系的でプロフェッショナル、そして目標志向です。特に仕事やフォーマルな場で、明確な説明と確かな進歩を求める学習者に最適です。',
    },
    '17j97xmo': {
      'en': 'Emma',
      'ja': 'エマ',
    },
    '9gy7qme1': {
      'en': '0%',
      'ja': '0%',
    },
    '5gvwc3ip': {
      'en': 'Emma',
      'ja': 'エマ',
    },
    '32g1jn6d': {
      'en': 'Travel',
      'ja': '旅行',
    },
    '5j61maxs': {
      'en': 'Chapters',
      'ja': '章',
    },
    '0h50ai45': {
      'en': '0/6',
      'ja': '0/6',
    },
    'outms3cb': {
      'en': 'Lessons',
      'ja': '教訓',
    },
    'pznjtqws': {
      'en': '0/30',
      'ja': '0/30',
    },
    '6phvdk68': {
      'en': 'Total XP',
      'ja': '合計XP',
    },
    '7v64z96r': {
      'en': '0 XP',
      'ja': '0 XP',
    },
    '7gof13a8': {
      'en': 'Chapters',
      'ja': '章',
    },
    'sax1sx14': {
      'en': 'Statistic',
      'ja': '統計',
    },
    'g0vdjawc': {
      'en': 'Beginner friendly',
      'ja': '初心者向け',
    },
    'zgl22ykx': {
      'en': '0%',
      'ja': '0%',
    },
    '9l83gtjc': {
      'en': 'Conversation focus',
      'ja': '会話の焦点',
    },
    '0n62nkse': {
      'en': '0%',
      'ja': '0%',
    },
    'yzcv6e0x': {
      'en': 'Structure & Grammar',
      'ja': '構造と文法',
    },
    'djr8dsw4': {
      'en': '0%',
      'ja': '0%',
    },
    '1yi8hotv': {
      'en': 'Summary',
      'ja': 'まとめ',
    },
    '0tilkvq7': {
      'en':
          'Emma brings fun, energy, and travel-themed lessons. She\'s spontaneous and upbeat-perfect if you like learning through exciting, real-life situations.',
      'ja':
          'エマは、楽しくエネルギッシュな、旅行をテーマにしたレッスンを提供しています。彼女は自発的で明るいので、刺激的でリアルなシチュエーションを通して学ぶのが好きな方にぴったりです。',
    },
    '5waj0n2n': {
      'en': 'Show Less',
      'ja': '表示を減らす',
    },
    'qt5wqg4b': {
      'en': '🧬 Personality',
      'ja': '🧬 性格',
    },
    '2m5a7eiy': {
      'en':
          'A kind and patient teacher who helps you ease into English through casual conversations. Great for beginners who want to build confidence at their own pace.',
      'ja':
          '親切で忍耐強い講師が、カジュアルな会話を通して、英語に慣れ親しむお手伝いをします。自分のペースで自信をつけたい初心者の方に最適です。',
    },
    '8avmdziq': {
      'en': '🧬 Personality',
      'ja': '🧬 性格',
    },
    'is4bsyy7': {
      'en':
          'A kind and patient teacher who helps you ease into English through casual conversations. Great for beginners who want to build confidence at their own pace.',
      'ja':
          '親切で忍耐強い講師が、カジュアルな会話を通して、英語に慣れ親しむお手伝いをします。自分のペースで自信をつけたい初心者の方に最適です。',
    },
    'm5kjqr9j': {
      'en': '🧬 Personality',
      'ja': '🧬 性格',
    },
    'h2rle393': {
      'en':
          'A kind and patient teacher who helps you ease into English through casual conversations. Great for beginners who want to build confidence at their own pace.',
      'ja':
          '親切で忍耐強い講師が、カジュアルな会話を通して、英語に慣れ親しむお手伝いをします。自分のペースで自信をつけたい初心者の方に最適です。',
    },
    'mnzt6b28': {
      'en': '🧬 Personality',
      'ja': '🧬 性格',
    },
    'd4tn6zz6': {
      'en':
          'A kind and patient teacher who helps you ease into English through casual conversations. Great for beginners who want to build confidence at their own pace.',
      'ja':
          '親切で忍耐強い講師が、カジュアルな会話を通して、英語に慣れ親しむお手伝いをします。自分のペースで自信をつけたい初心者の方に最適です。',
    },
    's6pqku2h': {
      'en': '🧬 Personality',
      'ja': '🧬 性格',
    },
    'twb2yhoh': {
      'en':
          'A kind and patient teacher who helps you ease into English through casual conversations. Great for beginners who want to build confidence at their own pace.',
      'ja':
          '親切で忍耐強い講師が、カジュアルな会話を通して、英語に慣れ親しむお手伝いをします。自分のペースで自信をつけたい初心者の方に最適です。',
    },
    'pjtlf39u': {
      'en': '🧬 Personality',
      'ja': '🧬 性格',
    },
    '26p097w8': {
      'en':
          'A kind and patient teacher who helps you ease into English through casual conversations. Great for beginners who want to build confidence at their own pace.',
      'ja':
          '親切で忍耐強い講師が、カジュアルな会話を通して、英語に慣れ親しむお手伝いをします。自分のペースで自信をつけたい初心者の方に最適です。',
    },
    'mfzfs1x6': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // editProfile
  {
    'jzti8bzy': {
      'en': 'Edit Profile',
      'ja': 'プロフィールを編集',
    },
    'og4br2ul': {
      'en': 'Full Name (in Kanji)',
      'ja': '氏名（漢字）',
    },
    'a1vdcx07': {
      'en': '*',
      'ja': '*',
    },
    'xourrwmc': {
      'en': 'Furinaga (phonetic spelling of full name in Katakana)',
      'ja': 'ふりなが（氏名のカタカナ表記）',
    },
    'kqr9h3z6': {
      'en': '*',
      'ja': '*',
    },
    'hcdee716': {
      'en': 'Phone number',
      'ja': '電話番号',
    },
    '73zly1dh': {
      'en': '(opsional)',
      'ja': '（オプション）',
    },
    'jgkqq3nt': {
      'en': 'Save Changes',
      'ja': '変更を保存',
    },
    'ic0er7gf': {
      'en': 'Field is required',
      'ja': 'このフィールドは必須です',
    },
    '82csliwj': {
      'en': '',
      'ja': '',
    },
    'u56b0ks1': {
      'en': 'Please choose an option from the dropdown',
      'ja': 'ドロップダウンからオプションを選択してください',
    },
    '9jhl7i02': {
      'en': 'Field is required',
      'ja': 'このフィールドは必須です',
    },
    'jkv8zevp': {
      'en': 'Please choose an option from the dropdown',
      'ja': 'ドロップダウンからオプションを選択してください',
    },
    '41lvbwho': {
      'en': 'Field is required',
      'ja': 'このフィールドは必須です',
    },
    '8j748o1w': {
      'en': 'Please choose an option from the dropdown',
      'ja': 'ドロップダウンからオプションを選択してください',
    },
    '7cpva96k': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // helpCenter
  {
    'jmgfqhqs': {
      'en': 'How can we help you today?',
      'ja': '本日はどのようなご用件でしょうか?',
    },
    '3qnrryct': {
      'en': 'Search...',
      'ja': '検索...',
    },
    'jkdw1i9w': {
      'en': 'Getting Started',
      'ja': 'はじめる',
    },
    'fbs3o9op': {
      'en': 'How do i create an account?',
      'ja': 'アカウントを作成するにはどうすればいいですか?',
    },
    'ziq9qmca': {
      'en': 'How to complete my profile',
      'ja': 'プロフィールを完成させる方法',
    },
    '3lnr1odp': {
      'en': 'Choosing your AI teacher',
      'ja': 'AI教師を選ぶ',
    },
    'lpm56n8i': {
      'en': 'How the placement test works',
      'ja': 'プレースメントテストの仕組み',
    },
    'enrtp3sm': {
      'en': 'Understanding your dashboard and\nprogress',
      'ja': 'ダッシュボードと進捗状況を理解する',
    },
    'a2kc4iyw': {
      'en': 'Chapters and Lessons',
      'ja': '章とレッスン',
    },
    'ezjwf5uw': {
      'en': 'How to start a lesson',
      'ja': 'レッスンを始める方法',
    },
    '3xth72cy': {
      'en':
          'What is the difference between free,\nunlocked, and premium lessons?',
      'ja': '無料レッスン、ロック解除済みレッスン、プレミアムレッスンの違いは何ですか？',
    },
    'ahebvwrl': {
      'en': 'Can I skip chapters or choose themes?',
      'ja': '章をスキップしたりテーマを選択したりできますか?',
    },
    'gn7j68bg': {
      'en': 'What do the lesson badges mean?',
      'ja': 'レッスンバッジは何を意味していますか?',
    },
    'fesuxmhi': {
      'en': 'AI Roleplay Lessons',
      'ja': 'AIロールプレイレッスン',
    },
    'wczuca0y': {
      'en': 'How does the AI roleplay work?',
      'ja': 'AI ロールプレイはどのように機能しますか?',
    },
    'uatrv4fd': {
      'en': 'What is evaluated in the roleplay?',
      'ja': 'ロールプレイでは何が評価されますか？',
    },
    '242pgum5': {
      'en': 'Understanding my evaluation results',
      'ja': '評価結果を理解する',
    },
    'iopt89ma': {
      'en': 'Can I retry a lesson?',
      'ja': 'レッスンを再試行できますか?',
    },
    'v6up3ylh': {
      'en': 'XP, Achievements & Certificates',
      'ja': 'XP、実績、証明書',
    },
    '5xgjqqgo': {
      'en': 'How to earn XP and badges',
      'ja': 'XPとバッジを獲得する方法',
    },
    '96yi22rd': {
      'en': 'Claiming XP after lessons',
      'ja': 'レッスン後にXPを請求する',
    },
    '5fxmga87': {
      'en': 'How to track streaks and milestones',
      'ja': '連続記録やマイルストーンを追跡する方法',
    },
    'd2lxchc4': {
      'en': 'Earning and downloading certificates',
      'ja': '証明書の取得とダウンロード',
    },
    'nbg8685n': {
      'en': 'Account & Settings',
      'ja': 'アカウント設定',
    },
    'nrkimev4': {
      'en': 'How to change username or email',
      'ja': 'ユーザー名またはメールアドレスを変更する方法',
    },
    'tgpkse5p': {
      'en': 'How to complete or edit profile info',
      'ja': 'プロフィール情報を入力または編集する方法',
    },
    'oxyqood8': {
      'en': 'How to log out or delete your account',
      'ja': 'アカウントをログアウトまたは削除する方法',
    },
    'wgsz0ewo': {
      'en': 'Notification settings and preferences',
      'ja': '通知設定と環境設定',
    },
    '4iin5goz': {
      'en': 'Subscription & Premium',
      'ja': 'サブスクリプションとプレミアム',
    },
    'pgadp5zw': {
      'en': 'What’s included in the Premium Plan?',
      'ja': 'プレミアムプランには何が含まれていますか?',
    },
    '9a2e2e26': {
      'en': 'How to upgrade to Premium',
      'ja': 'プレミアムへのアップグレード方法',
    },
    '5ieo3asi': {
      'en': 'Payment methods and billing issues',
      'ja': '支払い方法と請求に関する問題',
    },
    'vhif797r': {
      'en': 'Cancelling a subscription',
      'ja': 'サブスクリプションのキャンセル',
    },
    'v18ctbtj': {
      'en': 'Troubleshooting',
      'ja': 'トラブルシューティング',
    },
    'a7rhww00': {
      'en': 'Didn’t receive verification/reset email',
      'ja': '確認/リセットメールが届かない',
    },
    'uxjcibrr': {
      'en': 'App not loading or crashing',
      'ja': 'アプリが読み込まれない、またはクラッシュする',
    },
    'jtwy1ocl': {
      'en': 'AI not responding',
      'ja': 'AIが応答しない',
    },
    'e0lj821t': {
      'en': 'Lost XP or lesson progress',
      'ja': 'XPまたはレッスンの進捗状況の損失',
    },
    'hgi7qoqy': {
      'en': 'Privacy & Security',
      'ja': 'プライバシーとセキュリティ',
    },
    'b7lgvb77': {
      'en': 'How we handle your data',
      'ja': 'データの取り扱い方法',
    },
    '1f2s1fry': {
      'en': 'Password and account protection',
      'ja': 'パスワードとアカウントの保護',
    },
    '39e9id34': {
      'en': 'Understanding permissions',
      'ja': '権限の理解',
    },
    'xjck1vm0': {
      'en': 'Contact Us',
      'ja': 'お問い合わせ',
    },
    'qx4srgh5': {
      'en': 'Still need help? Reach out to our support team',
      'ja': 'まだサポートが必要ですか？サポートチームにお問い合わせください',
    },
    '4aha9cm1': {
      'en': 'In-app support form',
      'ja': 'アプリ内サポートフォーム',
    },
    'we2mo9gq': {
      'en': 'Email',
      'ja': 'メール',
    },
    'oeg8vmbg': {
      'en': 'LINE',
      'ja': 'ライン',
    },
    'mjfbloxl': {
      'en': 'Help Center',
      'ja': 'ヘルプセンター',
    },
    'k90jgnpj': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // settings
  {
    'j0jpjdxk': {
      'en': 'Version',
      'ja': 'バージョン',
    },
    '0ze5fwr4': {
      'en': 'Version 1.0.4',
      'ja': 'バージョン1.0.4',
    },
    '253optes': {
      'en': 'Logout',
      'ja': 'ログアウト',
    },
    'oqxn17so': {
      'en': 'Delete Account',
      'ja': 'アカウントを削除',
    },
    'td7ar8t0': {
      'en': 'Settings',
      'ja': '設定',
    },
    'jut713aq': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // sendFeedback
  {
    'wj2cee25': {
      'en': 'How was your overall\nexperience?',
      'ja': '全体的な体験はいかがでしたか？',
    },
    '7fh6htck': {
      'en': 'Care to share more about it?',
      'ja': 'それについてさらに詳しく教えていただけますか?',
    },
    '1xiorz3f': {
      'en': 'How can we do better',
      'ja': 'どうすればもっと良くなるか',
    },
    '2cyt97e0': {
      'en': 'Submit Feedback',
      'ja': 'フィードバックを送信',
    },
    '8p8twudd': {
      'en': 'Send Feedback',
      'ja': 'フィードバックを送信',
    },
    'cz65zszv': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // evaluating
  {
    'wotbyxrg': {
      'en': 'Evaluating your placement test',
      'ja': 'プレースメントテストの評価',
    },
    'q7hwf9ar': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // filterCL
  {
    'imthemif': {
      'en': 'Filter',
      'ja': 'フィルター',
    },
    'qx4behbf': {
      'en': 'Progress',
      'ja': '進捗',
    },
    'eff7661z': {
      'en': 'All',
      'ja': '全て',
    },
    'yapj4s77': {
      'en': 'Not Started',
      'ja': '開始されていません',
    },
    'sz2kxcfu': {
      'en': 'In Progress',
      'ja': '進行中',
    },
    'daoa1p22': {
      'en': 'Completed',
      'ja': '完了',
    },
    'fgf2hd9t': {
      'en': 'Difficulty (CEFR Level)',
      'ja': '難易度（CEFRレベル）',
    },
    'kusuphr7': {
      'en': 'All',
      'ja': '全て',
    },
    've40z85j': {
      'en': 'A1 - Beginner',
      'ja': 'A1 - 初心者',
    },
    'iqzw10si': {
      'en': 'A2 - Elementary',
      'ja': 'A2 - 初級',
    },
    'rvafsb0k': {
      'en': 'B1 - Intermediate',
      'ja': 'B1 - 中級',
    },
    'fspqq1cr': {
      'en': 'B2 - Upper Intermediate',
      'ja': 'B2 - 中上級',
    },
    'bewe0eos': {
      'en': 'C1 - Advanced',
      'ja': 'C1 - 上級',
    },
    'ljuowenr': {
      'en': 'C2- Proficient',
      'ja': 'C2- 熟練',
    },
    'dogpdmnr': {
      'en': 'Estimated Duration',
      'ja': '推定所要時間',
    },
    '8g3ivgkc': {
      'en': 'All',
      'ja': '全て',
    },
    'rixvrv3b': {
      'en': '0-5 minutes',
      'ja': '0～5分',
    },
    'an6z0e52': {
      'en': '5-10 minutes',
      'ja': '5～10分',
    },
    'gti7qciq': {
      'en': '10-20 minutes',
      'ja': '10～20分',
    },
    'z9fzti99': {
      'en': '20-30 minutes',
      'ja': '20～30分',
    },
    'seg3bmh6': {
      'en': '30+ minutes',
      'ja': '30分以上',
    },
    'uu3tn2hq': {
      'en': 'Apply Filter',
      'ja': 'フィルターを適用',
    },
    'ccdfmhmu': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // placementTest
  {
    'xlycspo8': {
      'en': 'Placement Test',
      'ja': 'プレースメントテスト',
    },
    '9m7sp7il': {
      'en': 'Want a personalized learning path?',
      'ja': 'パーソナライズされた学習パスをご希望ですか?',
    },
    'usrvdklc': {
      'en':
          'Take a quick speaking test with your AI teacher. \nWe\'ll recommend the best chapter to start based on your English level - but you can skip it if you prefer.',
      'ja':
          'AI講師と一緒に簡単なスピーキングテストを受けましょう。\nあなたの英語レベルに合わせて、最適な章をおすすめしますが、ご希望であればスキップすることもできます。',
    },
    '45q98g97': {
      'en': 'Start Placement Test!',
      'ja': 'プレースメントテストを開始します!',
    },
    '2eiq2an3': {
      'en': 'Skip for Now',
      'ja': '今はスキップ',
    },
    'r73mqzed': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // emailVerification
  {
    'k71245s5': {
      'en': 'Email verification link expired',
      'ja': 'メール認証リンクの有効期限が切れました',
    },
    'qasefzov': {
      'en': 'The link has expired or is invalid. Please request a new ',
      'ja': 'リンクは期限切れか無効です。新しいリンクをリクエストしてください。',
    },
    '4ynq5t10': {
      'en': 'verification email',
      'ja': '確認メール',
    },
    'x8tm8s2p': {
      'en': 'We’ve sent a verification link to ',
      'ja': '確認リンクを送信しました',
    },
    '2qiabws1': {
      'en': 'Verification email has been sent again',
      'ja': '確認メールが再送信されました',
    },
    'rg95qpj2': {
      'en': 'We’ve sent a new verification link to ',
      'ja': '新しい認証リンクを送信しました',
    },
    'qi7jemvx': {
      'en': ' Please check your inbox and click the link to continue',
      'ja': '受信トレイを確認し、リンクをクリックして続行してください',
    },
    'zj3vhtpp': {
      'en': 'We’ve sent a verification link to ',
      'ja': '確認リンクを送信しました',
    },
    '62o2rkx1': {
      'en': 'This email already verified!',
      'ja': 'このメールはすでに確認済みです。',
    },
    '1y77w62a': {
      'en': 'Congratulations your email account ',
      'ja': 'メールアカウントおめでとうございます',
    },
    'hht3pr87': {
      'en': ' has been verified',
      'ja': '確認されました',
    },
    'l9pnntf7': {
      'en': 'We’ve sent a verification link to ',
      'ja': '確認リンクを送信しました',
    },
    'i980e11b': {
      'en': 'A verification email has been sent',
      'ja': '確認メールが送信されました',
    },
    'd27nkuiv': {
      'en': 'We’ve sent a verification link to ',
      'ja': '確認リンクを送信しました',
    },
    'z2h84el5': {
      'en': ' Please check your inbox and click the link to continue',
      'ja': '受信トレイを確認し、リンクをクリックして続行してください',
    },
    'fhlbd18n': {
      'en': 'We’ve sent a verification link to ',
      'ja': '確認リンクを送信しました',
    },
    '56lhn39f': {
      'en': 'Resend Verification Email',
      'ja': '確認メールを再送信',
    },
    '603tw08l': {
      'en': 'Continue',
      'ja': '続く',
    },
    'axud253a': {
      'en': 'Resend Email',
      'ja': 'メールを再送信',
    },
    '3iilyzi6': {
      'en': 'Create Account with Email',
      'ja': 'メールでアカウントを作成',
    },
    'cwsrnkcv': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // emailVerified-not-used
  {
    '7jlwleur': {
      'en': 'Create Account with Email',
      'ja': 'メールでアカウントを作成',
    },
    'k0l2fxx0': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // emailExpired-not-used
  {
    'wzlkkxzm': {
      'en': 'Create Account with Email',
      'ja': 'メールでアカウントを作成',
    },
    'fbskscgs': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // emailResend-not-used
  {
    '4s1t5jbe': {
      'en': 'Create Account with Email',
      'ja': 'メールでアカウントを作成',
    },
    'thokqdog': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // cefrA1
  {
    '0k4284mz': {
      'en': 'What is CEFR?',
      'ja': 'CEFRとは何ですか？',
    },
    'hp6zlapl': {
      'en': 'The Common European Framework of Reference \n',
      'ja': 'ヨーロッパ共通参照枠',
    },
    'nkd6mss9': {
      'en': 'for Languages (CEFR) is an international standard \n',
      'ja': '言語のための国際標準（CEFR）',
    },
    'u4n594pu': {
      'en': 'that measures language proficiency. It helps \n',
      'ja': '言語能力を測定するものです。',
    },
    'p1q7qdtq': {
      'en': 'learners understand their current level and track\n',
      'ja': '学習者は自分の現在のレベルと進捗状況を理解する',
    },
    'mwwm3z7w': {
      'en': 'progress.',
      'ja': '進捗。',
    },
    'a7q1b36k': {
      'en': 'A1',
      'ja': 'A1',
    },
    '0ikjrchy': {
      'en': 'A2',
      'ja': 'A2',
    },
    'g4u639zy': {
      'en': 'B1',
      'ja': 'B1',
    },
    'f0b36jnh': {
      'en': 'B2',
      'ja': 'B2',
    },
    'kopwovzb': {
      'en': 'C1',
      'ja': 'C1',
    },
    'kjwn22ez': {
      'en': 'C2',
      'ja': 'C2',
    },
    'yrrc4xip': {
      'en': 'A1: Beginner',
      'ja': 'A1: 初心者',
    },
    'txs45dxm': {
      'en': 'Can understand and use basic phrases and introduce themselves.',
      'ja': '基本的なフレーズを理解して使用し、自己紹介することができます。',
    },
    'qqyhwdcs': {
      'en': 'Your Progress:',
      'ja': 'あなたの進捗状況:',
    },
    '6em5lhuk': {
      'en': '',
      'ja': '',
    },
    'nkq5h6ya': {
      'en': '80%',
      'ja': '80%',
    },
    'e204rzh3': {
      'en': 'Example:',
      'ja': '例：',
    },
    'ujqbhkd1': {
      'en': 'My name is Anna. I am from Japan.',
      'ja': '私の名前はアンナです。日本から来ました。',
    },
    'kh8u1trs': {
      'en': '翻訳:\n',
      'ja': '翻訳:',
    },
    'z8h49get': {
      'en': '日常で使う簡単な文を作れるようになる。',
      'ja': '日常で使える簡単な文章を作れるようになります。',
    },
    '4r4512ci': {
      'en': 'Goal: ',
      'ja': 'ゴール：',
    },
    'wlso65r9': {
      'en': 'Build simple sentences for everyday needs.',
      'ja': '日常のニーズに合わせて簡単な文章を作成します。',
    },
    'y17gsv2x': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // cefrA2
  {
    '94kz13za': {
      'en': 'What is CEFR?',
      'ja': 'CEFRとは何ですか？',
    },
    '7rb6huo7': {
      'en': 'The Common European Framework of Reference \n',
      'ja': 'ヨーロッパ共通参照枠',
    },
    'g6ghn1uw': {
      'en': 'for Languages (CEFR) is an international standard \n',
      'ja': '言語のための国際標準（CEFR）',
    },
    '25mg3pt1': {
      'en': 'that measures language proficiency. It helps \n',
      'ja': '言語能力を測定するものです。',
    },
    '1ji0ont5': {
      'en': 'learners understand their current level and track\n',
      'ja': '学習者は自分の現在のレベルと進捗状況を理解する',
    },
    'tv2xr7sn': {
      'en': 'progress.',
      'ja': '進捗。',
    },
    '7fx861ro': {
      'en': 'A1',
      'ja': 'A1',
    },
    '4ibc148n': {
      'en': 'A2',
      'ja': 'A2',
    },
    'np7ssloo': {
      'en': 'B1',
      'ja': 'B1',
    },
    'ioom9ero': {
      'en': 'B2',
      'ja': 'B2',
    },
    'tspimm74': {
      'en': 'C1',
      'ja': 'C1',
    },
    'el5q8due': {
      'en': 'C2',
      'ja': 'C2',
    },
    '0mgoujvb': {
      'en': 'A2: Elementary',
      'ja': 'A2: 初級',
    },
    '1j7pbk70': {
      'en': 'Can handle simple conversations on familiar topics.',
      'ja': '身近な話題についての簡単な会話ができます。',
    },
    'aely58i1': {
      'en': 'Your Progress:',
      'ja': 'あなたの進捗状況:',
    },
    'ej16x5hq': {
      'en': '',
      'ja': '',
    },
    'ubp2bz80': {
      'en': '80%',
      'ja': '80%',
    },
    'bqlg1so9': {
      'en': 'Example:',
      'ja': '例：',
    },
    '2w5pa7s5': {
      'en': 'I usually go to work at 9 a.m.',
      'ja': '私は通常午前9時に仕事に行きます。',
    },
    'xuih465w': {
      'en': '翻訳:\n',
      'ja': '翻訳:',
    },
    'u3ymvoi3': {
      'en': '身近な会話をシンプルにこなせるようになる。',
      'ja': '身近な会話をシンプルにできるようになる。',
    },
    'auk0p56c': {
      'en': 'Goal: ',
      'ja': 'ゴール：',
    },
    '0ftxg8qv': {
      'en': 'Communicate in simple, everyday situations.',
      'ja': '簡単な日常の状況でコミュニケーションをとる。',
    },
    'w6665er8': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // cefrB1
  {
    '2l1c3qfu': {
      'en': 'What is CEFR?',
      'ja': 'CEFRとは何ですか？',
    },
    'lazuej4q': {
      'en': 'The Common European Framework of Reference \n',
      'ja': 'ヨーロッパ共通参照枠',
    },
    'rmqb12zr': {
      'en': 'for Languages (CEFR) is an international standard \n',
      'ja': '言語のための国際標準（CEFR）',
    },
    'n0wvq1lt': {
      'en': 'that measures language proficiency. It helps \n',
      'ja': '言語能力を測定するものです。',
    },
    'xyau4cfk': {
      'en': 'learners understand their current level and track\n',
      'ja': '学習者は自分の現在のレベルと進捗状況を理解する',
    },
    'uxyntlz0': {
      'en': 'progress.',
      'ja': '進捗。',
    },
    'tz0uj979': {
      'en': 'A1',
      'ja': 'A1',
    },
    '22vf5kkz': {
      'en': 'A2',
      'ja': 'A2',
    },
    'gb863u9x': {
      'en': 'B1',
      'ja': 'B1',
    },
    'lauadt7w': {
      'en': 'B2',
      'ja': 'B2',
    },
    's9yh3wwo': {
      'en': 'C1',
      'ja': 'C1',
    },
    'nbvon3wm': {
      'en': 'C2',
      'ja': 'C2',
    },
    'p15rtqde': {
      'en': 'B1: Intermediate',
      'ja': 'B1: 中級',
    },
    'jei9tt1w': {
      'en':
          'Can deal with most situations while traveling and express opinions.',
      'ja': '旅行中のほとんどの状況に対処し、意見を表明できます。',
    },
    'jsjm8le0': {
      'en': 'Your Progress:',
      'ja': 'あなたの進捗状況:',
    },
    '3f535ra7': {
      'en': '',
      'ja': '',
    },
    'eufpycm1': {
      'en': '80%',
      'ja': '80%',
    },
    'c3aetvh6': {
      'en': 'Example:',
      'ja': '例：',
    },
    'i84h3h3i': {
      'en': 'I think learning English is very important\n',
      'ja': '英語を学ぶことはとても重要だと思います',
    },
    '023n69rt': {
      'en': 'for my career.',
      'ja': '私のキャリアのために。',
    },
    'd3b8y5hl': {
      'en': 'I think learning English is very important for my career.',
      'ja': '英語を学ぶことは私のキャリアにとって非常に重要だと思います。',
    },
    '8wiemf3o': {
      'en': '翻訳:\n',
      'ja': '翻訳:',
    },
    'j2l0yu8h': {
      'en': '正確さと詳しさを持って話す・書くこと。',
      'ja': '正確さと詳しくしさを持って話す・書くこと。',
    },
    'r6h205nc': {
      'en': 'Goal: ',
      'ja': 'ゴール：',
    },
    'wu14280a': {
      'en': 'Handle most travel and daily conversations\n',
      'ja': 'ほとんどの旅行や日常会話に対応',
    },
    '2zeuy42s': {
      'en': 'confidently.',
      'ja': '自信を持って。',
    },
    'ool19r1i': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // cefrB2
  {
    'covz28jn': {
      'en': 'What is CEFR?',
      'ja': 'CEFRとは何ですか？',
    },
    'k28ta3mn': {
      'en': 'The Common European Framework of Reference \n',
      'ja': 'ヨーロッパ共通参照枠',
    },
    'dy6j3rd8': {
      'en': 'for Languages (CEFR) is an international standard \n',
      'ja': '言語のための国際標準（CEFR）',
    },
    'h6j4iejl': {
      'en': 'that measures language proficiency. It helps \n',
      'ja': '言語能力を測定するものです。',
    },
    '07f8ifzl': {
      'en': 'learners understand their current level and track\n',
      'ja': '学習者は自分の現在のレベルと進捗状況を理解する',
    },
    'zx651xi1': {
      'en': 'progress.',
      'ja': '進捗。',
    },
    'imwddeeb': {
      'en': 'A1',
      'ja': 'A1',
    },
    'h3zjm2sg': {
      'en': 'A2',
      'ja': 'A2',
    },
    '0dmtuglg': {
      'en': 'B1',
      'ja': 'B1',
    },
    'tu2nwt32': {
      'en': 'B2',
      'ja': 'B2',
    },
    'r2vqzgpn': {
      'en': 'C1',
      'ja': 'C1',
    },
    '6tarr7g7': {
      'en': 'C2',
      'ja': 'C2',
    },
    '39jvhxhw': {
      'en': 'B2: Upper Intermediate',
      'ja': 'B2: 中上級',
    },
    'xt675y1q': {
      'en':
          'Can understand complex texts and interact fluently with native speakers.',
      'ja': '複雑なテキストを理解し、ネイティブスピーカーと流暢にやり取りすることができます。',
    },
    '9relmesu': {
      'en': 'Your Progress:',
      'ja': 'あなたの進捗状況:',
    },
    'g46b2lkl': {
      'en': '',
      'ja': '',
    },
    'vn0cna9p': {
      'en': '80%',
      'ja': '80%',
    },
    'l2gf4p20': {
      'en': 'Example:',
      'ja': '例：',
    },
    'pf92b5hh': {
      'en': 'Although it was challenging, I managed\n',
      'ja': '大変ではありましたが、なんとか',
    },
    'noj7q7us': {
      'en': 'to complete the project on time.”',
      'ja': 'プロジェクトを期限通りに完了させるためです。」',
    },
    '27uio3ye': {
      'en': 'I think learning English is very important for my career.',
      'ja': '英語を学ぶことは私のキャリアにとって非常に重要だと思います。',
    },
    'xxnphfpy': {
      'en': '翻訳:\n',
      'ja': '翻訳:',
    },
    'q761lx37': {
      'en': '正確さと詳しさを持って話す・書くこと。',
      'ja': '正確さと詳しくしさを持って話す・書くこと。',
    },
    'aw6lnrbb': {
      'en': 'Goal: ',
      'ja': 'ゴール：',
    },
    'lf4qm8t0': {
      'en': 'Speak and write with more accuracy and\n',
      'ja': 'より正確に話したり書いたりして',
    },
    '7wwwpaf5': {
      'en': 'detail.',
      'ja': '詳細。',
    },
    '0qsecwug': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // cefrC1
  {
    'u5p4mg2t': {
      'en': 'What is CEFR?',
      'ja': 'CEFRとは何ですか？',
    },
    '4lpl86mt': {
      'en': 'The Common European Framework of Reference \n',
      'ja': 'ヨーロッパ共通参照枠',
    },
    'daktziqp': {
      'en': 'for Languages (CEFR) is an international standard \n',
      'ja': '言語のための国際標準（CEFR）',
    },
    'jlis880i': {
      'en': 'that measures language proficiency. It helps \n',
      'ja': '言語能力を測定するものです。',
    },
    'r1r27gyc': {
      'en': 'learners understand their current level and track\n',
      'ja': '学習者は自分の現在のレベルと進捗状況を理解する',
    },
    'e7mh9307': {
      'en': 'progress.',
      'ja': '進捗。',
    },
    'a6yevl1h': {
      'en': 'A1',
      'ja': 'A1',
    },
    '2nzyoqo0': {
      'en': 'A2',
      'ja': 'A2',
    },
    'eq0cwjxy': {
      'en': 'B1',
      'ja': 'B1',
    },
    'rkahlcha': {
      'en': 'B2',
      'ja': 'B2',
    },
    'tpai9mvq': {
      'en': 'C1',
      'ja': 'C1',
    },
    'ecvch4md': {
      'en': 'C2',
      'ja': 'C2',
    },
    'm66kx2wz': {
      'en': 'C1: Advanced',
      'ja': 'C1: 上級',
    },
    'eaewzjne': {
      'en':
          'Can deal with most situations while traveling and express opinions.',
      'ja': '旅行中のほとんどの状況に対処し、意見を表明できます。',
    },
    'zlfj5dnh': {
      'en': 'Your Progress:',
      'ja': 'あなたの進捗状況:',
    },
    'lvonj1pk': {
      'en': '',
      'ja': '',
    },
    '29306ff9': {
      'en': '80%',
      'ja': '80%',
    },
    'r3s9p3vj': {
      'en': 'Example:',
      'ja': '例：',
    },
    '6rcon694': {
      'en': 'Had I known about the meeting earlier, I\n',
      'ja': 'もしこの会議についてもっと早く知っていたら、',
    },
    'x0sg3aih': {
      'en': 'would have prepared more thoroughly.',
      'ja': 'もっと徹底的に準備していただろう。',
    },
    '9nqbqjhs': {
      'en': 'I think learning English is very important for my career.',
      'ja': '英語を学ぶことは私のキャリアにとって非常に重要だと思います。',
    },
    'rc3e0rr2': {
      'en': '翻訳:\n',
      'ja': '翻訳:',
    },
    'wo962ali': {
      'en': 'ニュアンスや深みを持って自然に表現できる。',
      'ja': 'ニュアンスやニュアンスを持って自然に表現できる。',
    },
    'x9fbnqfs': {
      'en': 'Goal: ',
      'ja': 'ゴール：',
    },
    '1ucqv72l': {
      'en': 'Communicate naturally with nuance and depth.\n',
      'ja': 'ニュアンスと深みをもって自然にコミュニケーションします。',
    },
    'kfyj69mn': {
      'en': 'detail.',
      'ja': '詳細。',
    },
    '6vzf7t9c': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // cefrC2
  {
    '9qjwcbff': {
      'en': 'What is CEFR?',
      'ja': 'CEFRとは何ですか？',
    },
    '2jfz4i2u': {
      'en': 'The Common European Framework of Reference \n',
      'ja': 'ヨーロッパ共通参照枠',
    },
    '3rhu4mp8': {
      'en': 'for Languages (CEFR) is an international standard \n',
      'ja': '言語のための国際標準（CEFR）',
    },
    '62ugjdf7': {
      'en': 'that measures language proficiency. It helps \n',
      'ja': '言語能力を測定するものです。',
    },
    'nfwtff58': {
      'en': 'learners understand their current level and track\n',
      'ja': '学習者は自分の現在のレベルと進捗状況を理解する',
    },
    'bqgmcwz4': {
      'en': 'progress.',
      'ja': '進捗。',
    },
    'ltwuf291': {
      'en': 'A1',
      'ja': 'A1',
    },
    '1iewsucq': {
      'en': 'A2',
      'ja': 'A2',
    },
    'alhzmhwh': {
      'en': 'B1',
      'ja': 'B1',
    },
    'cv61atdm': {
      'en': 'B2',
      'ja': 'B2',
    },
    'ombh1668': {
      'en': 'C1',
      'ja': 'C1',
    },
    'km4zr6mo': {
      'en': 'C2',
      'ja': 'C2',
    },
    'sueo0k2u': {
      'en': 'C2: Proficient',
      'ja': 'C2: 熟練',
    },
    'gxpo6rit': {
      'en':
          'Can understand complex texts and interact fluently with native speakers.',
      'ja': '複雑なテキストを理解し、ネイティブスピーカーと流暢にやり取りすることができます。',
    },
    'ogivfb9u': {
      'en': 'Your Progress:',
      'ja': 'あなたの進捗状況:',
    },
    'lky98vhr': {
      'en': '',
      'ja': '',
    },
    'ylqw70au': {
      'en': '80%',
      'ja': '80%',
    },
    'mxmdbnj1': {
      'en': 'Example:',
      'ja': '例：',
    },
    'ofleetbe': {
      'en': 'Her speech conveyed a profound sense\n',
      'ja': '彼女のスピーチは深い意味を伝えた',
    },
    'za195s53': {
      'en': 'of optimism despite the complexity of\n',
      'ja': '複雑さにもかかわらず楽観的な',
    },
    '2xlog9ks': {
      'en': 'the issue.',
      'ja': '問題。',
    },
    '6a50x73b': {
      'en': 'I think learning English is very important for my career.',
      'ja': '英語を学ぶことは私のキャリアにとって非常に重要だと思います。',
    },
    '9fui33nr': {
      'en': '翻訳:\n',
      'ja': '翻訳:',
    },
    'diyodtyg': {
      'en': 'ほぼネイティブ並みの流暢さを持つこと。',
      'ja': 'ほぼネイティブの流れの流れを持つこと。',
    },
    'sbmcea13': {
      'en': 'Goal: ',
      'ja': 'ゴール：',
    },
    'a2ralj94': {
      'en': 'Near-native fluency in all contexts.',
      'ja': 'あらゆる状況においてネイティブに近い流暢さ。',
    },
    'mb320e1z': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // roleplay
  {
    'kyunul1u': {
      'en': 'Chapter 1',
      'ja': '第1章',
    },
    'ot3fm926': {
      'en': 'Self Introduction',
      'ja': '自己紹介',
    },
    'm76hkx3r': {
      'en': 'Not Started',
      'ja': '開始されていません',
    },
    'njj7hkc8': {
      'en': '10 Lessons',
      'ja': '10レッスン',
    },
    'v6svnvat': {
      'en': '3h 30m',
      'ja': '3時間30分',
    },
    'uo025jbg': {
      'en': '1500 XP',
      'ja': '1500XP',
    },
    'ftxohvvs': {
      'en': 'A1 - Beginner',
      'ja': 'A1 - 初心者',
    },
    '2et1287b': {
      'en': 'Description',
      'ja': '説明',
    },
    'wh9czppr': {
      'en':
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad mini',
      'ja':
          'ロレム・イプサム・ドルー・シット・アメット、コンセクテトゥール・アディピシング・エリート、セド・ド・エイウスモッド・テンポラ・インシディダント・ユー・レイバーとドローレ・マグナ・アリクア。 Ut enim 広告ミニ',
    },
    '2mc6fsk2': {
      'en': 'Show More',
      'ja': 'もっと見る',
    },
    '1od734nh': {
      'en': 'Lesson',
      'ja': 'レッスン',
    },
    'tghlsn32': {
      'en': 'All',
      'ja': '全て',
    },
    'ch52m7fv': {
      'en': '01',
      'ja': '01',
    },
    'sa7u6jn4': {
      'en': 'Introduction',
      'ja': '導入',
    },
    'm81rnpap': {
      'en': 'Casual',
      'ja': 'カジュアル',
    },
    'er70vyb8': {
      'en': '0%',
      'ja': '0%',
    },
    'omcgcuo1': {
      'en': '02',
      'ja': '02',
    },
    'o1k1v0ne': {
      'en': 'Getting Started',
      'ja': 'はじめる',
    },
    'osjia18p': {
      'en': 'Business',
      'ja': '仕事',
    },
    'sxs5q7fu': {
      'en': '0%',
      'ja': '0%',
    },
    'sbysuiib': {
      'en': '03',
      'ja': '03',
    },
    'l4ozumye': {
      'en': 'Out and About',
      'ja': '外出',
    },
    'm11a34rr': {
      'en': 'Travel',
      'ja': '旅行',
    },
    'i5sfgqv5': {
      'en': '0%',
      'ja': '0%',
    },
    'hghwrllr': {
      'en': 'Casual',
      'ja': 'カジュアル',
    },
    'zrsalgls': {
      'en': '01',
      'ja': '01',
    },
    'jiu62d34': {
      'en': 'Introduction',
      'ja': '導入',
    },
    'xenxm7k7': {
      'en': 'Casual',
      'ja': 'カジュアル',
    },
    'gijv8wsp': {
      'en': '0%',
      'ja': '0%',
    },
    'jzruqvrn': {
      'en': 'Business',
      'ja': '仕事',
    },
    'wwjtk2is': {
      'en': '01',
      'ja': '01',
    },
    'ltwmnwph': {
      'en': 'Getting Started',
      'ja': 'はじめる',
    },
    'mrd7zg24': {
      'en': 'Business',
      'ja': '仕事',
    },
    'etsq2mrf': {
      'en': '0%',
      'ja': '0%',
    },
    '88yyeemq': {
      'en': 'Travel',
      'ja': '旅行',
    },
    'ei1qrwdb': {
      'en': '01',
      'ja': '01',
    },
    '9yiyz6rv': {
      'en': 'Out and About',
      'ja': '外出',
    },
    '6pdyfus0': {
      'en': 'Travel',
      'ja': '旅行',
    },
    'xtu3sua5': {
      'en': '0%',
      'ja': '0%',
    },
    '6i2a7tl5': {
      'en': 'Chapters and Lessons',
      'ja': '章とレッスン',
    },
    'jh1s24wo': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // startRoleplay
  {
    'qp0f67ky': {
      'en': 'Chapters and Lessons',
      'ja': '章とレッスン',
    },
    'etf4zh44': {
      'en': 'Chapter 1',
      'ja': '第1章',
    },
    '3qsv5a6r': {
      'en': 'Self Introduction',
      'ja': '自己紹介',
    },
    'fiqnqnwg': {
      'en': '10 Lessons',
      'ja': '10レッスン',
    },
    'dh4fp2rm': {
      'en': '3h 30m',
      'ja': '3時間30分',
    },
    'x808cytt': {
      'en': '1500 XP',
      'ja': '1500XP',
    },
    'ablqj4o3': {
      'en': 'A1 - Beginner',
      'ja': 'A1 - 初心者',
    },
    'tvefnait': {
      'en': 'Description',
      'ja': '説明',
    },
    '9h7o5unf': {
      'en':
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad mini',
      'ja':
          'ロレム・イプサム・ドルー・シット・アメット、コンセクテトゥール・アディピシング・エリート、セド・ド・エイウスモッド・テンポラ・インシディダント・ユー・レイバーとドローレ・マグナ・アリクア。 Ut enim 広告ミニ',
    },
    'oypvt4zq': {
      'en': 'Show More',
      'ja': 'もっと見る',
    },
    'j3qfg1fh': {
      'en': 'Lesson',
      'ja': 'レッスン',
    },
    'ffbtu7jh': {
      'en': 'All',
      'ja': '全て',
    },
    'mt6fats7': {
      'en': '01',
      'ja': '01',
    },
    'op2xmkwr': {
      'en': 'Introduction',
      'ja': '導入',
    },
    'fcjfmmr5': {
      'en': 'Casual',
      'ja': 'カジュアル',
    },
    '9rke2fr4': {
      'en': '02',
      'ja': '02',
    },
    'jd774bj5': {
      'en': 'Getting Started',
      'ja': 'はじめる',
    },
    'os6hnzl0': {
      'en': 'Business',
      'ja': '仕事',
    },
    'y4oxw8vj': {
      'en': '0%',
      'ja': '0%',
    },
    'vopqsrys': {
      'en': '03',
      'ja': '03',
    },
    'bsbk88vf': {
      'en': 'Out and About',
      'ja': '外出',
    },
    'r3qrsxbl': {
      'en': 'Travel',
      'ja': '旅行',
    },
    '4yrkty7t': {
      'en': '0%',
      'ja': '0%',
    },
    'iqfpuh85': {
      'en': 'Casual',
      'ja': 'カジュアル',
    },
    'tz0adqkm': {
      'en': '01',
      'ja': '01',
    },
    'zel6fc1h': {
      'en': 'Introduction',
      'ja': '導入',
    },
    'h9hqmp6k': {
      'en': 'Casual',
      'ja': 'カジュアル',
    },
    '10f3lz0d': {
      'en': '0%',
      'ja': '0%',
    },
    'mm524agh': {
      'en': 'Business',
      'ja': '仕事',
    },
    'tts18isv': {
      'en': '01',
      'ja': '01',
    },
    '75zz99ym': {
      'en': 'Getting Started',
      'ja': 'はじめる',
    },
    'lu7oygv5': {
      'en': 'Business',
      'ja': '仕事',
    },
    'nih02n5j': {
      'en': '0%',
      'ja': '0%',
    },
    'jfgicuah': {
      'en': 'Travel',
      'ja': '旅行',
    },
    'ouev1eoa': {
      'en': '01',
      'ja': '01',
    },
    'b2y3lh93': {
      'en': 'Out and About',
      'ja': '外出',
    },
    'z70uv2ks': {
      'en': 'Travel',
      'ja': '旅行',
    },
    'yh1q2t4s': {
      'en': '0%',
      'ja': '0%',
    },
    'wls9glt7': {
      'en': 'Chapters and Lessons',
      'ja': '章とレッスン',
    },
    '8hkub2w7': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // vocabularyList
  {
    'focaj79s': {
      'en': 'Search...',
      'ja': '検索...',
    },
    'x0696v84': {
      'en': 'Vocabulary Unlocked',
      'ja': '語彙のロック解除',
    },
    'uc0wmj1a': {
      'en': '',
      'ja': '',
    },
    'fflnc5j1': {
      'en': '5%',
      'ja': '5%',
    },
    'udc8zohh': {
      'en': 'You have ',
      'ja': 'あなたが持っている',
    },
    'oxzdw4na': {
      'en': '+1 new words',
      'ja': '新しい単語 +1',
    },
    'ie0vt3e9': {
      'en': 'View Glossary',
      'ja': '用語集を見る',
    },
    'qzu0gz3d': {
      'en': 'Practice',
      'ja': '練習する',
    },
    '02k51vcn': {
      'en': 'A',
      'ja': 'あ',
    },
    'flil7abx': {
      'en': 'Apple',
      'ja': 'りんご',
    },
    'dz4svqnp': {
      'en': 'りんご',
      'ja': 'りんご',
    },
    '240ulmyp': {
      'en': 'New Word',
      'ja': '新しい単語',
    },
    'dz9lt88i': {
      'en': 'Arrive',
      'ja': '到着',
    },
    'dxh2ifxn': {
      'en': '到着する（とうちゃくする）',
      'ja': '到着する（とうちゃくする）',
    },
    'co1kud7y': {
      'en': 'B',
      'ja': 'B',
    },
    'wk2okkvi': {
      'en': 'C',
      'ja': 'C',
    },
    '2p5f8nvt': {
      'en': 'D',
      'ja': 'D',
    },
    'qrslx570': {
      'en': 'E',
      'ja': 'E',
    },
    '8u7qblh0': {
      'en': 'F',
      'ja': 'F',
    },
    'o6d7cm59': {
      'en': 'G',
      'ja': 'G',
    },
    '5ehr4cq4': {
      'en': 'H',
      'ja': 'H',
    },
    'tazevexp': {
      'en': 'I',
      'ja': '私',
    },
    'bkkwnymb': {
      'en': 'J',
      'ja': 'J',
    },
    '0ajw1ztx': {
      'en': 'K',
      'ja': 'K',
    },
    '18kihkmy': {
      'en': 'L',
      'ja': 'L',
    },
    '0ybwftnz': {
      'en': 'M',
      'ja': 'M',
    },
    'trsk9mh6': {
      'en': 'N',
      'ja': '北',
    },
    '4o2b009z': {
      'en': 'O',
      'ja': 'お',
    },
    '7tt66kal': {
      'en': 'P',
      'ja': 'P',
    },
    'cmo3imxb': {
      'en': 'Q',
      'ja': '質問',
    },
    's35kzzhw': {
      'en': 'R',
      'ja': 'R',
    },
    'nzpds07q': {
      'en': 'S',
      'ja': 'S',
    },
    'mevxesdp': {
      'en': 'T',
      'ja': 'T',
    },
    '339mql07': {
      'en': 'U',
      'ja': 'あなた',
    },
    'mf7lweol': {
      'en': 'V',
      'ja': 'V',
    },
    'fiz8g2qp': {
      'en': 'W',
      'ja': 'W',
    },
    'cnwq8bd9': {
      'en': 'X',
      'ja': 'X',
    },
    'o2rgvc17': {
      'en': 'Y',
      'ja': 'はい',
    },
    'x4uxodtd': {
      'en': 'Z',
      'ja': 'Z',
    },
    'oly73mvd': {
      'en': 'A',
      'ja': 'あ',
    },
    '130wq1bf': {
      'en': 'B',
      'ja': 'B',
    },
    'ox6ieaez': {
      'en': 'C',
      'ja': 'C',
    },
    'akt1457h': {
      'en': 'D',
      'ja': 'D',
    },
    '3gubzbat': {
      'en': 'E',
      'ja': 'E',
    },
    'mbb92lqw': {
      'en': 'F',
      'ja': 'F',
    },
    '1mhwomk7': {
      'en': 'G',
      'ja': 'G',
    },
    'byx17d1d': {
      'en': 'H',
      'ja': 'H',
    },
    'vhet74nt': {
      'en': 'I',
      'ja': '私',
    },
    'r812l02a': {
      'en': 'J',
      'ja': 'J',
    },
    '8mu3g4tp': {
      'en': 'K',
      'ja': 'K',
    },
    'j5fy5gl7': {
      'en': 'L',
      'ja': 'L',
    },
    'mz2nifwa': {
      'en': 'M',
      'ja': 'M',
    },
    '86bdrjaw': {
      'en': 'N',
      'ja': '北',
    },
    'dtwmc5yb': {
      'en': 'O',
      'ja': 'お',
    },
    '7guan005': {
      'en': 'P',
      'ja': 'P',
    },
    '8m31ph3v': {
      'en': 'Q',
      'ja': '質問',
    },
    'tmov4hlb': {
      'en': 'R',
      'ja': 'R',
    },
    'tv3saj3a': {
      'en': 'S',
      'ja': 'S',
    },
    'u4kmi6zd': {
      'en': 'T',
      'ja': 'T',
    },
    '0trgygol': {
      'en': 'U',
      'ja': 'あなた',
    },
    'mhsblr8b': {
      'en': 'V',
      'ja': 'V',
    },
    'tgjv2uvf': {
      'en': 'W',
      'ja': 'W',
    },
    'qjt83w50': {
      'en': 'X',
      'ja': 'X',
    },
    'xwqfpzgv': {
      'en': 'Y',
      'ja': 'はい',
    },
    'rbifphdi': {
      'en': 'Z',
      'ja': 'Z',
    },
    'ixs21k1l': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // filterVocabulary
  {
    '0ipzb0x8': {
      'en': 'Filter',
      'ja': 'フィルター',
    },
    'iuzdwsmi': {
      'en': 'Sort by',
      'ja': '並べ替え',
    },
    'xk3vk91f': {
      'en': 'A-Z (English)',
      'ja': 'A-Z（英語）',
    },
    'kqh7bg3g': {
      'en': 'A-Z (Japanese)',
      'ja': 'A-Z（日本語）',
    },
    'x134hruu': {
      'en': 'Most Recently Unlocked',
      'ja': '最近ロック解除されたもの',
    },
    'a5lb2u99': {
      'en': 'Oldest Unlocked',
      'ja': '最も古いロック解除',
    },
    'we2cz7dz': {
      'en': 'Type/ Parts of Speech',
      'ja': '種類/品詞',
    },
    'az96hc6b': {
      'en': 'All',
      'ja': '全て',
    },
    '3olsibg7': {
      'en': 'Noun',
      'ja': '名詞',
    },
    'qhcfpbu0': {
      'en': 'Verb',
      'ja': '動詞',
    },
    'jqvwl6v4': {
      'en': 'Adjective',
      'ja': '形容詞',
    },
    '0ow22twy': {
      'en': 'Adverb',
      'ja': '副詞',
    },
    'k16hvnbv': {
      'en': 'Pronoun',
      'ja': '代名詞',
    },
    'w4dkywvf': {
      'en': 'Preposition',
      'ja': '前置詞',
    },
    '71e7n74p': {
      'en': 'Conjunction',
      'ja': '接続詞',
    },
    '9iv3hlna': {
      'en': 'Interjection',
      'ja': '間投詞',
    },
    'yw1mcnp3': {
      'en': 'Phrase / Expression',
      'ja': 'フレーズ/表現',
    },
    '8hvy7g6x': {
      'en': 'Chapter',
      'ja': '章',
    },
    'agxkd32p': {
      'en': 'All',
      'ja': '全て',
    },
    '8g7es9kk': {
      'en': 'Ch 1',
      'ja': '第1章',
    },
    'dltd4pei': {
      'en': 'Ch 2',
      'ja': '第2章',
    },
    'r3enob9l': {
      'en': 'Ch 3',
      'ja': '第3章',
    },
    '6xu5zgbw': {
      'en': 'Ch 4',
      'ja': '第4章',
    },
    'aciualke': {
      'en': 'Reset',
      'ja': 'リセット',
    },
    'pwq2c2bw': {
      'en': 'Apply Filter',
      'ja': 'フィルターを適用',
    },
    'xe16hgb4': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // vocabularyFilterview
  {
    '3xaz4aec': {
      'en': 'Search...',
      'ja': '検索...',
    },
    't3yd55cd': {
      'en': 'Verb',
      'ja': '動詞',
    },
    '2m6hsclv': {
      'en': 'Ch 2',
      'ja': '第2章',
    },
    'r54835f3': {
      'en': 'Vocabulary Unlocked',
      'ja': '語彙のロック解除',
    },
    'kqaj992k': {
      'en': '',
      'ja': '',
    },
    '38htycux': {
      'en': '5%',
      'ja': '5%',
    },
    'bwv4ks72': {
      'en': 'You have ',
      'ja': 'あなたが持っている',
    },
    '0rmtwe7x': {
      'en': '+1 new words',
      'ja': '新しい単語 +1',
    },
    '0xkd9xtl': {
      'en': 'View Glossary',
      'ja': '用語集を見る',
    },
    '0yrjjef8': {
      'en': 'Practice',
      'ja': '練習する',
    },
    'wx4zbu6o': {
      'en': 'A',
      'ja': 'あ',
    },
    'gnfockmm': {
      'en': 'Apple',
      'ja': 'りんご',
    },
    'qjxp21gt': {
      'en': 'りんご',
      'ja': 'りんご',
    },
    'ss9vl5rg': {
      'en': 'New Word',
      'ja': '新しい単語',
    },
    'ip2mxgja': {
      'en': 'Arrive',
      'ja': '到着',
    },
    't7ndxwpr': {
      'en': '到着する（とうちゃくする）',
      'ja': '到着する（とうちゃくする）',
    },
    'agqznkqn': {
      'en': 'B',
      'ja': 'B',
    },
    'v08h3a7h': {
      'en': 'C',
      'ja': 'C',
    },
    'pq1ca6an': {
      'en': 'D',
      'ja': 'D',
    },
    'x1d7ozdo': {
      'en': 'E',
      'ja': 'E',
    },
    'dqe8nkbb': {
      'en': 'F',
      'ja': 'F',
    },
    'v5kkb0s5': {
      'en': 'G',
      'ja': 'G',
    },
    'dr7p0oqq': {
      'en': 'H',
      'ja': 'H',
    },
    'vz7nj25p': {
      'en': 'I',
      'ja': '私',
    },
    's9wckb9z': {
      'en': 'J',
      'ja': 'J',
    },
    'gnobfurc': {
      'en': 'K',
      'ja': 'K',
    },
    'kxlslszy': {
      'en': 'L',
      'ja': 'L',
    },
    'txab4mjy': {
      'en': 'M',
      'ja': 'M',
    },
    'x33dp36z': {
      'en': 'N',
      'ja': '北',
    },
    '9acxuc7e': {
      'en': 'O',
      'ja': 'お',
    },
    '09a577ec': {
      'en': 'P',
      'ja': 'P',
    },
    'ervff2a1': {
      'en': 'Q',
      'ja': '質問',
    },
    'rajhqgny': {
      'en': 'R',
      'ja': 'R',
    },
    'css7540c': {
      'en': 'S',
      'ja': 'S',
    },
    'c9ll0j2z': {
      'en': 'T',
      'ja': 'T',
    },
    '6iu8j2yb': {
      'en': 'U',
      'ja': 'あなた',
    },
    'k3vutdrw': {
      'en': 'V',
      'ja': 'V',
    },
    '9ko4vq6r': {
      'en': 'W',
      'ja': 'W',
    },
    'r4d6trep': {
      'en': 'X',
      'ja': 'X',
    },
    '3edcbj26': {
      'en': 'Y',
      'ja': 'はい',
    },
    '6f0p25fw': {
      'en': 'Z',
      'ja': 'Z',
    },
    'vf46iri6': {
      'en': 'A',
      'ja': 'あ',
    },
    '0qkbd2w6': {
      'en': 'B',
      'ja': 'B',
    },
    'fd1muvu5': {
      'en': 'C',
      'ja': 'C',
    },
    'h8inkoyx': {
      'en': 'D',
      'ja': 'D',
    },
    '7zz45sm0': {
      'en': 'E',
      'ja': 'E',
    },
    'wvbg1mea': {
      'en': 'F',
      'ja': 'F',
    },
    '4rrd2wb3': {
      'en': 'G',
      'ja': 'G',
    },
    'sp28yqwx': {
      'en': 'H',
      'ja': 'H',
    },
    'k7wa7ryk': {
      'en': 'I',
      'ja': '私',
    },
    'xq523nvf': {
      'en': 'J',
      'ja': 'J',
    },
    '34qcxo9m': {
      'en': 'K',
      'ja': 'K',
    },
    'v25wd0w2': {
      'en': 'L',
      'ja': 'L',
    },
    'vma1pbjz': {
      'en': 'M',
      'ja': 'M',
    },
    'g07kxbto': {
      'en': 'N',
      'ja': '北',
    },
    'wgvdgb0i': {
      'en': 'O',
      'ja': 'お',
    },
    'k7v7pjgu': {
      'en': 'P',
      'ja': 'P',
    },
    'q1ckcvdm': {
      'en': 'Q',
      'ja': '質問',
    },
    'xiqkobt7': {
      'en': 'R',
      'ja': 'R',
    },
    't6bujl32': {
      'en': 'S',
      'ja': 'S',
    },
    '1q23wegi': {
      'en': 'T',
      'ja': 'T',
    },
    '5iz4rddv': {
      'en': 'U',
      'ja': 'あなた',
    },
    'ot8xvasb': {
      'en': 'V',
      'ja': 'V',
    },
    '738b6b7c': {
      'en': 'W',
      'ja': 'W',
    },
    'q125jca6': {
      'en': 'X',
      'ja': 'X',
    },
    'otb8t6kc': {
      'en': 'Y',
      'ja': 'はい',
    },
    'yv987mf8': {
      'en': 'Z',
      'ja': 'Z',
    },
    'wxdhh47j': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // vocabularyGlossary
  {
    'aslnzjr2': {
      'en': 'Search...',
      'ja': '検索...',
    },
    '2oaidv18': {
      'en': 'Vocabulary Unlocked',
      'ja': '語彙のロック解除',
    },
    'pxyvfiq7': {
      'en': '',
      'ja': '',
    },
    'u2e70ihw': {
      'en': '5%',
      'ja': '5%',
    },
    '1q7svnld': {
      'en': 'You have ',
      'ja': 'あなたが持っている',
    },
    'tkrjz637': {
      'en': '+1 new words',
      'ja': '新しい単語 +1',
    },
    '7nt6411g': {
      'en': 'View Vocab List',
      'ja': '語彙リストを表示',
    },
    'jqhc5m8m': {
      'en': 'Practice',
      'ja': '練習する',
    },
    'r43hppfv': {
      'en': 'A',
      'ja': 'あ',
    },
    'ifdnsbgj': {
      'en': 'Item',
      'ja': 'アイテム',
    },
    'rdd37yt4': {
      'en': 'Type',
      'ja': 'タイプ',
    },
    'nwpwabc3': {
      'en': 'Translation',
      'ja': '翻訳',
    },
    'u3urplrw': {
      'en': 'Apple',
      'ja': 'りんご',
    },
    'd6tlc89y': {
      'en': 'Apple',
      'ja': 'りんご',
    },
    '56d9qg7b': {
      'en': 'Noun',
      'ja': '名詞',
    },
    '5wae8ql7': {
      'en': 'Verb',
      'ja': '動詞',
    },
    'rkgk0fje': {
      'en': 'りんご',
      'ja': 'りんご',
    },
    'lj6j4rvk': {
      'en': '到着する（とうちゃくする）',
      'ja': '到着する（とうちゃくする）',
    },
    'qrk03tmx': {
      'en': 'B',
      'ja': 'B',
    },
    '0likhuyc': {
      'en': 'C',
      'ja': 'C',
    },
    '84tgw76u': {
      'en': 'D',
      'ja': 'D',
    },
    '3izxayfz': {
      'en': 'E',
      'ja': 'E',
    },
    'krokb8ri': {
      'en': 'F',
      'ja': 'F',
    },
    '68a8m24j': {
      'en': 'G',
      'ja': 'G',
    },
    'doxhsdzx': {
      'en': 'H',
      'ja': 'H',
    },
    '3k98w2r1': {
      'en': 'I',
      'ja': '私',
    },
    'i2imxx3i': {
      'en': 'J',
      'ja': 'J',
    },
    'fiqtzj6e': {
      'en': 'K',
      'ja': 'K',
    },
    'sf6bbjsf': {
      'en': 'L',
      'ja': 'L',
    },
    '345839dl': {
      'en': 'M',
      'ja': 'M',
    },
    'tqgnnpdy': {
      'en': 'N',
      'ja': '北',
    },
    'y3xie643': {
      'en': 'O',
      'ja': 'お',
    },
    'otr0lqqr': {
      'en': 'P',
      'ja': 'P',
    },
    '2m2uwvwk': {
      'en': 'Q',
      'ja': '質問',
    },
    '6qmpr3s8': {
      'en': 'R',
      'ja': 'R',
    },
    'rz0i04zu': {
      'en': 'S',
      'ja': 'S',
    },
    'ks1o22o5': {
      'en': 'T',
      'ja': 'T',
    },
    'jf22x9vf': {
      'en': 'U',
      'ja': 'あなた',
    },
    '8h5w6fpn': {
      'en': 'V',
      'ja': 'V',
    },
    'mmwafe17': {
      'en': 'W',
      'ja': 'W',
    },
    'iyp99lma': {
      'en': 'X',
      'ja': 'X',
    },
    '9cdggzlv': {
      'en': 'Y',
      'ja': 'はい',
    },
    '2hot8hn6': {
      'en': 'Z',
      'ja': 'Z',
    },
    'q63oluqf': {
      'en': 'A',
      'ja': 'あ',
    },
    'bwj30ekd': {
      'en': 'B',
      'ja': 'B',
    },
    '50oqehzl': {
      'en': 'C',
      'ja': 'C',
    },
    'pd560gus': {
      'en': 'D',
      'ja': 'D',
    },
    'odhlrnwx': {
      'en': 'E',
      'ja': 'E',
    },
    'qtmpapfn': {
      'en': 'F',
      'ja': 'F',
    },
    '9ie2p1rb': {
      'en': 'G',
      'ja': 'G',
    },
    'avmd3ysf': {
      'en': 'H',
      'ja': 'H',
    },
    '6f0gh9tr': {
      'en': 'I',
      'ja': '私',
    },
    'rh8bcg3b': {
      'en': 'J',
      'ja': 'J',
    },
    'bxeigmhn': {
      'en': 'K',
      'ja': 'K',
    },
    'hqqcdtjg': {
      'en': 'L',
      'ja': 'L',
    },
    'wne93jar': {
      'en': 'M',
      'ja': 'M',
    },
    '4zqn37kn': {
      'en': 'N',
      'ja': '北',
    },
    'n469bvu3': {
      'en': 'O',
      'ja': 'お',
    },
    'h1zmrfxg': {
      'en': 'P',
      'ja': 'P',
    },
    'r3lmcu20': {
      'en': 'Q',
      'ja': '質問',
    },
    'esiyd13i': {
      'en': 'R',
      'ja': 'R',
    },
    'flvxr775': {
      'en': 'S',
      'ja': 'S',
    },
    '2czvgvzf': {
      'en': 'T',
      'ja': 'T',
    },
    '4sjnpv0d': {
      'en': 'U',
      'ja': 'あなた',
    },
    'tbu88dbj': {
      'en': 'V',
      'ja': 'V',
    },
    'df1s2dkh': {
      'en': 'W',
      'ja': 'W',
    },
    '194r3ldo': {
      'en': 'X',
      'ja': 'X',
    },
    'z8mjab1d': {
      'en': 'Y',
      'ja': 'はい',
    },
    '5wg627uo': {
      'en': 'Z',
      'ja': 'Z',
    },
    'scadmogn': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // vocabularyPractice
  {
    'c0xbavot': {
      'en': 'Flash Card Practice',
      'ja': 'フラッシュカード練習',
    },
    'iam9kuiz': {
      'en': 'A1 - Beginner',
      'ja': 'A1 - 初心者',
    },
    'w6cp7gyb': {
      'en': '',
      'ja': '',
    },
    'bxa7fzmy': {
      'en': '1 card reviewed',
      'ja': '1枚のカードをレビューしました',
    },
    'x2wp27kc': {
      'en': '20 cards',
      'ja': '20枚のカード',
    },
    'lz7eobhk': {
      'en': 'Apple',
      'ja': 'りんご',
    },
    'zyzdgjly': {
      'en': 'Noun',
      'ja': '名詞',
    },
    'lmw1a7kc': {
      'en': '意味：',
      'ja': '意味：',
    },
    'pzaoo1qh': {
      'en': 'りんご',
      'ja': 'りんご',
    },
    '5q3kq08y': {
      'en': 'Swipe right if you are confident\n',
      'ja': '自信があるなら右にスワイプしてください',
    },
    '8n8rztbf': {
      'en': 'Swipe left if you need more practice',
      'ja': 'もっと練習したい場合は左にスワイプしてください',
    },
    'ftbq8r7n': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // answerSection
  {
    'n9nnnb2e': {
      'en': 'Flash Card Practice',
      'ja': 'フラッシュカード練習',
    },
    '7emq0cs7': {
      'en': 'A1 - Beginner',
      'ja': 'A1 - 初心者',
    },
    '6wi5wtk0': {
      'en': '',
      'ja': '',
    },
    '2ozrrm31': {
      'en': '1 card reviewed',
      'ja': '1枚のカードをレビューしました',
    },
    'ykwiva7p': {
      'en': '20 cards',
      'ja': '20枚のカード',
    },
    'g430gde4': {
      'en': 'Review your mistake',
      'ja': '間違いを振り返る',
    },
    'qhqjb566': {
      'en': 'Answer with the right translation',
      'ja': '正しい翻訳で答えてください',
    },
    'rx7yypko': {
      'en': 'Apple',
      'ja': 'りんご',
    },
    'wg0vyz04': {
      'en': 'Noun',
      'ja': '名詞',
    },
    'vzg7a4is': {
      'en': 'Fill in the answer...',
      'ja': '答えを入力してください...',
    },
    '6negtkjn': {
      'en': 'Continue',
      'ja': '続く',
    },
    '9jlpu52w': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // practiceResult
  {
    'e2r7i6np': {
      'en': 'Flash Card Practice',
      'ja': 'フラッシュカード練習',
    },
    '68l5mkrr': {
      'en': 'Vocabulary',
      'ja': '語彙',
    },
    'p1by23zx': {
      'en': 'Time Spent',
      'ja': '費やした時間',
    },
    '3dprrqvi': {
      'en': '02:31',
      'ja': '02:31',
    },
    'tlh47j4m': {
      'en': 'XP Gained',
      'ja': '獲得したXP',
    },
    'b0ckcy2i': {
      'en': '02:31',
      'ja': '02:31',
    },
    'kivr4145': {
      'en': 'Accuracy',
      'ja': '正確さ',
    },
    'jqxsozlb': {
      'en': '100%',
      'ja': '100%',
    },
    'mw8n3wzc': {
      'en': 'Item',
      'ja': 'アイテム',
    },
    '0cr5f23q': {
      'en': 'Performance',
      'ja': 'パフォーマンス',
    },
    '1h2kww9h': {
      'en': 'Apple',
      'ja': 'りんご',
    },
    '50q2hzhn': {
      'en': 'Arrive',
      'ja': '到着',
    },
    'me9uo8xx': {
      'en': 'Excellent',
      'ja': '素晴らしい',
    },
    'j116j154': {
      'en': 'Good',
      'ja': '良い',
    },
    'nxuz912t': {
      'en': 'Continue',
      'ja': '続く',
    },
    'v5yj5qxt': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // reviewLesson
  {
    '58027b72': {
      'en': 'Daily Review',
      'ja': '毎日のレビュー',
    },
    'tu6upcto': {
      'en': '',
      'ja': '',
    },
    '50x74npu': {
      'en': 'Answer with the right translation',
      'ja': '正しい翻訳で答えてください',
    },
    'cdng8con': {
      'en': 'Apple',
      'ja': 'りんご',
    },
    'gknx9l8y': {
      'en': 'Noun',
      'ja': '名詞',
    },
    'i151eub1': {
      'en': 'Fill in the answer...',
      'ja': '答えを入力してください...',
    },
    'oyk082wq': {
      'en': 'Continue',
      'ja': '続く',
    },
    'rf7vy1rl': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // reviewResult
  {
    'ba4uzgp0': {
      'en': 'Daily Review',
      'ja': '毎日のレビュー',
    },
    't0mx903w': {
      'en': 'Time Spent',
      'ja': '費やした時間',
    },
    'a8zftm6h': {
      'en': '02:31',
      'ja': '02:31',
    },
    'a6dpw2xt': {
      'en': 'XP Gained',
      'ja': '獲得したXP',
    },
    'p9h8kpue': {
      'en': '02:31',
      'ja': '02:31',
    },
    '4i29v50j': {
      'en': 'Accuracy',
      'ja': '正確さ',
    },
    'afrwwk0g': {
      'en': '100%',
      'ja': '100%',
    },
    '6dxwht6v': {
      'en': 'Continue',
      'ja': '続く',
    },
    'zpvzn45y': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // leaderboardMain
  {
    'nh68f4vb': {
      'en': 'Leaderboard',
      'ja': 'リーダーボード',
    },
    'bj1hys9i': {
      'en': 'Weekly Ranking Challenge',
      'ja': 'ウィークリーランキングチャレンジ',
    },
    '4l4eflob': {
      'en':
          'Climb the ranks by earning XP through lessons, roleplays, and achievements. The top 3 learners will earn bonus XP every week!',
      'ja': 'レッスン、ロールプレイ、そして実績を通してXPを獲得し、ランクを上げて進みましょう。毎週上位3名にはボーナスXPが贈られます！',
    },
    '3zh1ga2c': {
      'en': 'Next Reset in: ',
      'ja': '次回のリセットまで:',
    },
    'ufi4906f': {
      'en': '6d 23h 59m 30s',
      'ja': '6日 23時間 59分 30秒',
    },
    '353ocrdp': {
      'en': 'Next Reset in: ',
      'ja': '次回のリセットまで:',
    },
    'pjyou1ym': {
      'en': '1',
      'ja': '1',
    },
    'qd4acqf4': {
      'en': 'matchacookie22',
      'ja': 'マッチアクッキー22',
    },
    'zin1bpoq': {
      'en': '1500 XP',
      'ja': '1500XP',
    },
    'c2r488f5': {
      'en': '2',
      'ja': '2',
    },
    'p980c8oh': {
      'en': 'cloud_master88',
      'ja': 'クラウドマスター88',
    },
    'tds6ib45': {
      'en': '1500 XP',
      'ja': '1500XP',
    },
    'cj52ecig': {
      'en': '3',
      'ja': '3',
    },
    't6uwi7dw': {
      'en': 'pinkgirl_11',
      'ja': 'ピンクガール_11',
    },
    'bz3jdz0b': {
      'en': '1500 XP',
      'ja': '1500XP',
    },
    'xwy90cz6': {
      'en': '4',
      'ja': '4',
    },
    'ibz7fi2w': {
      'en': 'mrcatlover123',
      'ja': 'mrcatlover123',
    },
    'hie9is39': {
      'en': '1500 XP',
      'ja': '1500XP',
    },
    'un6621nh': {
      'en': 'Upgrade Zone',
      'ja': 'アップグレードゾーン',
    },
    '14gygwgh': {
      'en': '5',
      'ja': '5',
    },
    '9z5c0ju8': {
      'en': 'mrcatlover123',
      'ja': 'mrcatlover123',
    },
    '4kx4hjv9': {
      'en': '1500 XP',
      'ja': '1500XP',
    },
    'ff1r16dm': {
      'en': '6',
      'ja': '6',
    },
    'nkgik82f': {
      'en': 'mrcatlover123',
      'ja': 'mrcatlover123',
    },
    '1dpcbmzp': {
      'en': '1500 XP',
      'ja': '1500XP',
    },
    '2zoz861a': {
      'en': '7',
      'ja': '7',
    },
    'eswxzx7f': {
      'en': 'mrcatlover123',
      'ja': 'mrcatlover123',
    },
    '6ugklg8w': {
      'en': '1500 XP',
      'ja': '1500XP',
    },
    '5eiwj107': {
      'en': '8',
      'ja': '8',
    },
    '69us2pbz': {
      'en': 'mrcatlover123',
      'ja': 'mrcatlover123',
    },
    'uaxravuf': {
      'en': '1500 XP',
      'ja': '1500XP',
    },
    '5bm7xn2v': {
      'en': '9',
      'ja': '9',
    },
    '4q1nz6tx': {
      'en': 'mrcatlover123',
      'ja': 'mrcatlover123',
    },
    'afbpesj3': {
      'en': '1500 XP',
      'ja': '1500XP',
    },
    '3oz7v5gd': {
      'en': '10',
      'ja': '10',
    },
    'z1i3swt4': {
      'en': 'mrcatlover123',
      'ja': 'mrcatlover123',
    },
    'w0206be2': {
      'en': '1500 XP',
      'ja': '1500XP',
    },
    '731c4mw1': {
      'en': 'Drop Zone',
      'ja': 'ドロップゾーン',
    },
    'sm63ebuo': {
      'en': '11',
      'ja': '11',
    },
    'chqoqx1i': {
      'en': 'mrcatlover123',
      'ja': 'mrcatlover123',
    },
    'wuc65avo': {
      'en': '1500 XP',
      'ja': '1500XP',
    },
    'o9khcz5r': {
      'en': '12',
      'ja': '12',
    },
    '7gqgpfsq': {
      'en': 'mrcatlover123',
      'ja': 'mrcatlover123',
    },
    'cbwp9afc': {
      'en': '1500 XP',
      'ja': '1500XP',
    },
    'vc8om4cm': {
      'en': '13',
      'ja': '13',
    },
    'hyzy72dj': {
      'en': 'mrcatlover123',
      'ja': 'mrcatlover123',
    },
    '8w2yccd7': {
      'en': '1500 XP',
      'ja': '1500XP',
    },
    '0m79o6ey': {
      'en': '14',
      'ja': '14',
    },
    'i842qibz': {
      'en': 'mrcatlover123',
      'ja': 'mrcatlover123',
    },
    'nh93zktt': {
      'en': '1500 XP',
      'ja': '1500XP',
    },
    'wimecdh8': {
      'en': '15',
      'ja': '15',
    },
    'vnh8riyx': {
      'en': 'mrcatlover123',
      'ja': 'mrcatlover123',
    },
    'zgh88kox': {
      'en': '1500 XP',
      'ja': '1500XP',
    },
    '7w32ocqq': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // streakMain
  {
    'enrichpk': {
      'en': 'Streak',
      'ja': 'リーダーボード',
    },
    'cm2iowp3': {
      'en': '0',
      'ja': '',
    },
    'le6lemux': {
      'en': 'day streak!',
      'ja': '',
    },
    'zhn6x1vr': {
      'en': 'Sun',
      'ja': '',
    },
    'z19652xe': {
      'en': 'Mon',
      'ja': '',
    },
    '63cmjqzs': {
      'en': 'Tue',
      'ja': '',
    },
    'cx42y004': {
      'en': 'Wed',
      'ja': '',
    },
    '6jay0jt7': {
      'en': 'Thu',
      'ja': '',
    },
    '5fhdicdc': {
      'en': 'Fri',
      'ja': '',
    },
    'mz63l8j8': {
      'en': 'Sat',
      'ja': '',
    },
    '20qkghx8': {
      'en': 'Skipping a day would reset it',
      'ja': '',
    },
    'gqdvso0o': {
      'en': 'Milestone',
      'ja': '',
    },
    '41qnggom': {
      'en': '7',
      'ja': '',
    },
    'rli8huz9': {
      'en': 'Freezes Used',
      'ja': '',
    },
    '64l9p7pt': {
      'en': '0',
      'ja': '',
    },
    'lync6xph': {
      'en': 'June 2025',
      'ja': '',
    },
    'm3ldlmjr': {
      'en': 'Sun',
      'ja': '',
    },
    'xns3g7av': {
      'en': '1',
      'ja': '',
    },
    'zb9vjlk4': {
      'en': '8',
      'ja': '',
    },
    '43gsr180': {
      'en': '15',
      'ja': '',
    },
    '76uzzdvf': {
      'en': '22',
      'ja': '',
    },
    's7ft1wr7': {
      'en': '29',
      'ja': '',
    },
    'qn2gl3gt': {
      'en': 'Mon',
      'ja': '',
    },
    'ul23s8l3': {
      'en': '2',
      'ja': '',
    },
    'rnqq67g6': {
      'en': '9',
      'ja': '',
    },
    '3m0dye5l': {
      'en': '16',
      'ja': '',
    },
    'u5gnh9dv': {
      'en': '23',
      'ja': '',
    },
    'm4zhfnjj': {
      'en': '30',
      'ja': '',
    },
    'h16ge5r7': {
      'en': 'Tue',
      'ja': '',
    },
    'ivtzoirj': {
      'en': '3',
      'ja': '',
    },
    'h9xqk4g1': {
      'en': '10',
      'ja': '',
    },
    '91l9idc3': {
      'en': '17',
      'ja': '',
    },
    'aafiojcs': {
      'en': '24',
      'ja': '',
    },
    'hs96i75y': {
      'en': 'Wed',
      'ja': '',
    },
    'o84wc3ng': {
      'en': '4',
      'ja': '',
    },
    '043j60ns': {
      'en': '11',
      'ja': '',
    },
    'hde730uz': {
      'en': '18',
      'ja': '',
    },
    '7dm16mit': {
      'en': '25',
      'ja': '',
    },
    'vxizsk8b': {
      'en': 'Thu',
      'ja': '',
    },
    'ajvsxw3g': {
      'en': '5',
      'ja': '',
    },
    '105hocgi': {
      'en': '12',
      'ja': '',
    },
    'z658ez7z': {
      'en': '19',
      'ja': '',
    },
    'rdxev4o9': {
      'en': '26',
      'ja': '',
    },
    'ui4b11c3': {
      'en': 'Fri',
      'ja': '',
    },
    'shfpph9n': {
      'en': '6',
      'ja': '',
    },
    'wnilu4gx': {
      'en': '13',
      'ja': '',
    },
    'z7l5ykb0': {
      'en': '20',
      'ja': '',
    },
    'drhjydi6': {
      'en': '27',
      'ja': '',
    },
    '1kw62pyx': {
      'en': 'Sat',
      'ja': '',
    },
    'r79xvcat': {
      'en': '7',
      'ja': '',
    },
    '6qyv7vaz': {
      'en': '14',
      'ja': '',
    },
    'ru570uzr': {
      'en': '21',
      'ja': '',
    },
    'qnib00lr': {
      'en': '28',
      'ja': '',
    },
    'bacx4rre': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // dailyGoal
  {
    'ew5im68k': {
      'en': 'Daily Learning Goal',
      'ja': '',
    },
    'hanwfgqo': {
      'en': '',
      'ja': '',
    },
    'pza2wkpa': {
      'en': '100%',
      'ja': '5%',
    },
    '75gdpfri': {
      'en': 'Quest List',
      'ja': '',
    },
    'sxv6cv9f': {
      'en': '3/3',
      'ja': '',
    },
    'bf6v5xol': {
      'en': 'Get 3 correct answers in a row',
      'ja': '',
    },
    '3sqvu8hf': {
      'en': '',
      'ja': '',
    },
    '0qaa9zdi': {
      'en': '3/3',
      'ja': '',
    },
    'wk3e4cde': {
      'en': 'Match 5 words with the correct meaning',
      'ja': '',
    },
    '23r7yogz': {
      'en': '',
      'ja': '',
    },
    'qy5beix9': {
      'en': '3/3',
      'ja': '',
    },
    'grrq20hq': {
      'en': 'Spend 15 minutes on learning',
      'ja': '',
    },
    'ipxuffun': {
      'en': '',
      'ja': '',
    },
    'c7bvwzce': {
      'en': '3/3',
      'ja': '',
    },
    '34ghsqu1': {
      'en': 'Daily Learning Goal',
      'ja': 'フィードバックを送信',
    },
    '6xhv2fec': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // profileNew
  {
    'qan9lcv3': {
      'en': 'Silver League',
      'ja': '',
    },
    '4y84fv8s': {
      'en': '0',
      'ja': '',
    },
    'fdh7u7p8': {
      'en': 'Following',
      'ja': '',
    },
    't5wcple0': {
      'en': '0',
      'ja': '',
    },
    're7j2xw2': {
      'en': 'Followers',
      'ja': '',
    },
    'coqwn5xn': {
      'en': 'Find Friends',
      'ja': '',
    },
    'xc7rna6m': {
      'en': 'Leaderboard',
      'ja': 'リーダーボード',
    },
    '8dwuixqe': {
      'en': 'Settings',
      'ja': '設定',
    },
    'mcrmekl6': {
      'en': 'Level',
      'ja': 'レベル',
    },
    '7xqelx0k': {
      'en': '',
      'ja': '',
    },
    'plxjcvig': {
      'en': '0%',
      'ja': '0%',
    },
    'wqr6oepg': {
      'en': '0/1500',
      'ja': '0/1500',
    },
    'c0stuy9y': {
      'en': 'XP',
      'ja': 'XP',
    },
    '157sorwz': {
      'en': '0',
      'ja': '0',
    },
    '5j6ymwoc': {
      'en': 'days streak',
      'ja': '日数連続',
    },
    'ylpvv9xf': {
      'en': '0',
      'ja': '0',
    },
    '56plp6c3': {
      'en': 'Badges',
      'ja': 'バッジ',
    },
    '11fflkdk': {
      'en': '0',
      'ja': '0',
    },
    '5yxl52jq': {
      'en': 'Lessons',
      'ja': '教訓',
    },
    'lbje5jsj': {
      'en': '0',
      'ja': '0',
    },
    'kowlg8uw': {
      'en': 'Time spent',
      'ja': '費やした時間',
    },
    '12g0141w': {
      'en': 'Profile',
      'ja': 'プロフィール',
    },
  },
  // findFriends
  {
    't0kc9mr3': {
      'en': 'Search...',
      'ja': '検索...',
    },
    'ayatv0lg': {
      'en': 'Recommended',
      'ja': '',
    },
    'ss9lj1j9': {
      'en': '田中 太郎',
      'ja': 'マッチアクッキー22',
    },
    'els4yi3u': {
      'en': '@mrcatlover123',
      'ja': '',
    },
    'n6s28tog': {
      'en': 'Follow',
      'ja': '',
    },
    'xklloa9y': {
      'en': '田中 太郎',
      'ja': 'マッチアクッキー22',
    },
    'zzc20qtt': {
      'en': '@mrcatlover123',
      'ja': '',
    },
    'w2g6okb2': {
      'en': 'Follow',
      'ja': '',
    },
    '5d8aos1r': {
      'en': '田中 太郎',
      'ja': 'マッチアクッキー22',
    },
    '1esu8wja': {
      'en': '@mrcatlover123',
      'ja': '',
    },
    'f37tmlya': {
      'en': 'Follow',
      'ja': '',
    },
    '4kghxict': {
      'en': '田中 太郎',
      'ja': 'マッチアクッキー22',
    },
    'essccuju': {
      'en': '@mrcatlover123',
      'ja': '',
    },
    'n0xiy015': {
      'en': 'Follow',
      'ja': '',
    },
    'b3omec4p': {
      'en': '田中 太郎',
      'ja': 'マッチアクッキー22',
    },
    'h77hmkh1': {
      'en': '@mrcatlover123',
      'ja': '',
    },
    'q70d6tue': {
      'en': 'Follow',
      'ja': '',
    },
    'l7c2kidp': {
      'en': 'Find Friends',
      'ja': '通知',
    },
    'tr31xzyx': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // viewUser
  {
    'c1b0qcwy': {
      'en': '@mrcatlover123',
      'ja': '',
    },
    'vx8sioyp': {
      'en': '田中 太郎',
      'ja': '',
    },
    '91fxeu7z': {
      'en': '@mrcatlover123',
      'ja': '',
    },
    'ku8bjaye': {
      'en': 'Silver League',
      'ja': '',
    },
    'd6m1fld3': {
      'en': '0',
      'ja': '',
    },
    'vqpxapjy': {
      'en': 'Following',
      'ja': '',
    },
    'niacb5o1': {
      'en': '0',
      'ja': '',
    },
    'wo5ok7xu': {
      'en': 'Followers',
      'ja': '',
    },
    'xwhjlkil': {
      'en': 'Follow',
      'ja': '',
    },
    '214paksf': {
      'en': '0',
      'ja': '0',
    },
    'sxj42xcj': {
      'en': 'days streak',
      'ja': '日数連続',
    },
    'wrxn3bv5': {
      'en': '0',
      'ja': '0',
    },
    'najrdatj': {
      'en': 'Badges',
      'ja': 'バッジ',
    },
    'prvpno5l': {
      'en': '0',
      'ja': '0',
    },
    'k9dg4dlv': {
      'en': 'Lessons',
      'ja': '教訓',
    },
    'acxvdxev': {
      'en': '0',
      'ja': '0',
    },
    '7uxrtwhp': {
      'en': 'Time spent',
      'ja': '費やした時間',
    },
    'fk174nl1': {
      'en': 'Report User',
      'ja': '',
    },
    'afcatejr': {
      'en': 'Block User',
      'ja': '',
    },
    '1ahyzkc6': {
      'en': 'Profile',
      'ja': 'プロフィール',
    },
  },
  // followers
  {
    'm0l9py10': {
      'en': '@mrcatlover123 Friends',
      'ja': '',
    },
    'ph484s3y': {
      'en': 'Following',
      'ja': '',
    },
    'xqqac34o': {
      'en': '田中 太郎',
      'ja': 'マッチアクッキー22',
    },
    'wx21ddq2': {
      'en': '@mrcatlover123',
      'ja': '',
    },
    'aixfturk': {
      'en': 'Follow',
      'ja': '',
    },
    '09ciue9z': {
      'en': '田中 太郎',
      'ja': 'マッチアクッキー22',
    },
    'oyp0ltkf': {
      'en': '@mrcatlover123',
      'ja': '',
    },
    '2ljh2c1f': {
      'en': 'Followed',
      'ja': '',
    },
    '3ry3yzz9': {
      'en': '田中 太郎',
      'ja': 'マッチアクッキー22',
    },
    '4shd2v6k': {
      'en': '@mrcatlover123',
      'ja': '',
    },
    'z7xsh2as': {
      'en': 'Follow',
      'ja': '',
    },
    '020m9x1z': {
      'en': '田中 太郎',
      'ja': 'マッチアクッキー22',
    },
    'zikuha8v': {
      'en': '@mrcatlover123',
      'ja': '',
    },
    'cjym0gzu': {
      'en': 'Follow',
      'ja': '',
    },
    'zwqhblb4': {
      'en': '田中 太郎',
      'ja': 'マッチアクッキー22',
    },
    'ckainoma': {
      'en': '@mrcatlover123',
      'ja': '',
    },
    '3kmspqrv': {
      'en': 'Follow',
      'ja': '',
    },
    'cax9mroz': {
      'en': 'Followers',
      'ja': '',
    },
    's277rae9': {
      'en': '田中 太郎',
      'ja': 'マッチアクッキー22',
    },
    'a84my59k': {
      'en': '@mrcatlover123',
      'ja': '',
    },
    'dhskf8cq': {
      'en': 'Follow',
      'ja': '',
    },
    '60n6kxsm': {
      'en': '田中 太郎',
      'ja': 'マッチアクッキー22',
    },
    'r0kqpkza': {
      'en': '@mrcatlover123',
      'ja': '',
    },
    'wc23dcy9': {
      'en': 'Followed',
      'ja': '',
    },
    'c0fizf7s': {
      'en': '田中 太郎',
      'ja': 'マッチアクッキー22',
    },
    '3k9r1itz': {
      'en': '@mrcatlover123',
      'ja': '',
    },
    'eldueiao': {
      'en': 'Follow',
      'ja': '',
    },
    'hps4hl4a': {
      'en': '田中 太郎',
      'ja': 'マッチアクッキー22',
    },
    '24ejoxpr': {
      'en': '@mrcatlover123',
      'ja': '',
    },
    's7alhk23': {
      'en': 'Follow',
      'ja': '',
    },
    '64etgp3v': {
      'en': '田中 太郎',
      'ja': 'マッチアクッキー22',
    },
    '65dfzd2r': {
      'en': '@mrcatlover123',
      'ja': '',
    },
    'gb3z1y5l': {
      'en': 'Follow',
      'ja': '',
    },
    'wd8x1c2m': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // blockedUser
  {
    'lae4iab3': {
      'en': '@mrcatlover123',
      'ja': '',
    },
    'rhjr18y0': {
      'en': '田中 太郎',
      'ja': '',
    },
    'v8cdqeh9': {
      'en': '@mrcatlover123',
      'ja': '',
    },
    'uv4h7z4b': {
      'en': 'Silver League',
      'ja': '',
    },
    'ol8klcj0': {
      'en': '0',
      'ja': '',
    },
    'n0k8zp8p': {
      'en': 'Following',
      'ja': '',
    },
    '6quc89i1': {
      'en': '0',
      'ja': '',
    },
    'r3g6oxrc': {
      'en': 'Followers',
      'ja': '',
    },
    '0atujmtp': {
      'en': 'Blocked',
      'ja': '',
    },
    'tly3vowg': {
      'en':
          'You have blocked this user. They can’t follow or interact with you.',
      'ja': '',
    },
    '7a33k2yz': {
      'en': 'Unblock User',
      'ja': '',
    },
    'etf92qzw': {
      'en': 'Report User',
      'ja': '',
    },
    '5pcx4fd2': {
      'en': 'Profile',
      'ja': 'プロフィール',
    },
  },
  // testquery
  {
    'ticx8npk': {
      'en': 'Home',
      'ja': '家',
    },
  },
  // clearnotifPopup
  {
    'tl9z1ruz': {
      'en': 'Clear All Notifications?',
      'ja': 'すべての通知をクリアしますか?',
    },
    '9plze5jp': {
      'en':
          'This actions will remove all your notifications. You won\'t be able to view them again',
      'ja': 'この操作を行うと、すべての通知が削除されます。今後は表示できなくなります。',
    },
    '4svdbl6r': {
      'en': 'Cancel',
      'ja': 'キャンセル',
    },
    '4s38acfc': {
      'en': 'Clear All',
      'ja': 'すべてクリア',
    },
  },
  // buttonStart
  {
    'nf4spr8n': {
      'en': 'Start now!',
      'ja': '今すぐ始めましょう！',
    },
  },
  // buttonCreate
  {
    '1jld4up6': {
      'en': 'Continue with Email',
      'ja': 'メールで続行',
    },
    '1x9g6bny': {
      'en': 'Continue with Line',
      'ja': 'ラインを続ける',
    },
    'odi8g37u': {
      'en': 'Continue with Google',
      'ja': 'Googleで続行',
    },
    'bf1er10k': {
      'en': 'Continue with Apple',
      'ja': 'Googleで続行',
    },
  },
  // navbar
  {
    '5n1xdtou': {
      'en': 'Home',
      'ja': '家',
    },
    'c5774muj': {
      'en': 'Group',
      'ja': 'グループ',
    },
    'pik5k9qd': {
      'en': 'Vocab',
      'ja': '語彙',
    },
    '9h20626s': {
      'en': 'Profile',
      'ja': 'プロフィール',
    },
  },
  // buttonLogin
  {
    'brlg2fgv': {
      'en': 'Continue with Email',
      'ja': 'メールで続行',
    },
    'uol2vf5r': {
      'en': 'Continue with Line',
      'ja': 'ラインを続ける',
    },
    '8mpox3q2': {
      'en': 'Continue with Google',
      'ja': 'Googleで続行',
    },
    'ypukf23v': {
      'en': 'Continue with Apple',
      'ja': 'Googleで続行',
    },
  },
  // accountSetting
  {
    'bffrzb3o': {
      'en': 'Account',
      'ja': 'アカウント',
    },
    'y2ql7nwb': {
      'en': 'Edit Profile',
      'ja': 'プロフィールを編集',
    },
    'sjnxnbag': {
      'en': 'Change Password',
      'ja': 'パスワードを変更する',
    },
    'j32tqtid': {
      'en': 'Account Information',
      'ja': 'アカウント情報',
    },
    'eizm151s': {
      'en': 'Notifications Settings',
      'ja': '通知設定',
    },
    'ehug1kms': {
      'en': 'Placement Test',
      'ja': 'プレースメントテスト',
    },
  },
  // supportSetting
  {
    '44e15kty': {
      'en': 'Support',
      'ja': 'サポート',
    },
    '44k6i23q': {
      'en': 'Help Center',
      'ja': 'ヘルプセンター',
    },
    'lufg79zq': {
      'en': 'Send Feedback',
      'ja': 'フィードバックを送信',
    },
    'zh5eud2l': {
      'en': 'Terms and Conditions',
      'ja': '利用規約',
    },
    'rs27ergk': {
      'en': 'Privacy Policy',
      'ja': 'プライバシーポリシー',
    },
  },
  // learningNotif
  {
    '287tz10j': {
      'en': 'Learning Notifications',
      'ja': '学習通知',
    },
    'd2m5m7wv': {
      'en': 'Lessons Reminder ',
      'ja': 'レッスンのリマインダー',
    },
    'wfd9skn2': {
      'en':
          'Stay on track with your learning goals with regular study reminders',
      'ja': '定期的な学習リマインダーで学習目標の達成をサポート',
    },
    '8qms2dmj': {
      'en':
          'Stay on track with your learning goals with regular study reminders',
      'ja': '定期的な学習リマインダーで学習目標の達成をサポート',
    },
    '9u19yhh9': {
      'en': 'New Chapter or Lesson Released',
      'ja': '新しい章またはレッスンが公開されました',
    },
    '9s4rgzvf': {
      'en': 'Get notified when new learning content is available.',
      'ja': '新しい学習コンテンツが利用可能になったときに通知を受け取ります。',
    },
    '6996n06a': {
      'en': 'Get notified when new learning content is available.',
      'ja': '新しい学習コンテンツが利用可能になったときに通知を受け取ります。',
    },
  },
  // logoutPopup
  {
    'ec13a5ft': {
      'en': 'Log Out?',
      'ja': 'ログアウト？',
    },
    'rwdlhw3p': {
      'en':
          'Are you sure you want to logout?\nYou can always sign back in to continue where you left off.',
      'ja': 'ログアウトしてもよろしいですか？\nいつでもサインインし直して、中断したところから再開できます。',
    },
    'dnabkpo8': {
      'en': 'Cancel',
      'ja': 'キャンセル',
    },
    '3ipdzk34': {
      'en': 'Log Out',
      'ja': 'ログアウト',
    },
  },
  // deleteAccPopup
  {
    'atnrek3n': {
      'en': 'Delete Your Account?',
      'ja': 'アカウントを削除しますか?',
    },
    'av85wwje': {
      'en':
          'This action will permanently delete your account and all your data, including your progress, achievements, and XP.',
      'ja': 'この操作により、アカウントと、進行状況、実績、XP を含むすべてのデータが完全に削除されます。',
    },
    'mxqus9pe': {
      'en': 'To confirm please type',
      'ja': '確認するには入力してください',
    },
    'htg5ik5u': {
      'en': 'DELETE',
      'ja': '消去',
    },
    'so71o2ow': {
      'en': 'below.',
      'ja': '下に。',
    },
    'al5ye67w': {
      'en': '',
      'ja': '',
    },
    'zu1c79rh': {
      'en': 'Type DELETE to confirm',
      'ja': '確認するには「DELETE」と入力してください',
    },
    'lpcwcf9x': {
      'en': 'Cancel',
      'ja': 'キャンセル',
    },
    'p5pzgcnu': {
      'en': 'Delete Account',
      'ja': 'アカウントを削除',
    },
  },
  // sarahExtra
  {
    'tfmhtp1j': {
      'en': '🧬 Personality',
      'ja': '🧬 性格',
    },
    'muc42f6o': {
      'en':
          'Sarah is your friendly and easygoing English teacher who makes you feel comfortable from the very first word. She’s patient, warm, and always ready with gentle encouragement—perfect for anyone who’s just starting out.',
      'ja':
          'サラはフレンドリーで気さくな英語講師で、最初の一言からあなたをリラックスさせてくれます。彼女は忍耐強く、温かく、そして常に優しく励ましてくれます。英語を始めたばかりの方にぴったりです。',
    },
    'lldyd4gn': {
      'en': '🧑‍🏫 Teaching Style',
      'ja': '🧑‍🏫 指導スタイル',
    },
    'wpy4w6ww': {
      'en':
          'Sarah loves helping learners build confidence through everyday conversation. She focuses on casual, real-world English so you can start chatting naturally, step by step.',
      'ja':
          'サラは、学習者が日常会話を通して自信をつけられるようサポートすることが大好きです。彼女はカジュアルでリアルな英語に焦点を当てているので、段階的に自然な会話を始められます。',
    },
    '747c1t0j': {
      'en': '🌟 Strengths',
      'ja': '🌟 強み',
    },
    'rvz2i3e3': {
      'en':
          '• Everyday phrases and vocabulary\n• Small talk and daily situations\n• Clear and slow pronunciation',
      'ja': '• 日常的なフレーズと語彙\n• 雑談や日常的な状況\n• 明瞭でゆっくりとした発音',
    },
    'la40btxn': {
      'en': '🎯 Best For',
      'ja': '🎯 最適な用途',
    },
    '375g6qbx': {
      'en':
          'Beginner learners who feel shy or nervous about speaking and want a kind, supportive guide to ease into English.',
      'ja': '話すことに恥ずかしさや緊張を感じ、英語に慣れるための親切でサポート的なガイドを求めている初心者学習者。',
    },
    'e5ksddtv': {
      'en': '🎤 Voice Style',
      'ja': '🎤 声のスタイル',
    },
    'slzirjcx': {
      'en':
          'Calm, clear, and friendly—like a big sister who’s always cheering you on.',
      'ja': '穏やかで、明晰で、親しみやすく、いつも応援してくれるお姉さんのような人です。',
    },
    'fgeczcct': {
      'en': '💡 Fun Fact',
      'ja': '💡おもしろ事実',
    },
    '6gntcm7n': {
      'en':
          'Sarah loves coffee and often uses café scenarios to teach you how to order food or make small talk!',
      'ja': 'サラはコーヒーが大好きなので、よくカフェのシナリオを使って食べ物の注文方法や雑談の仕方を教えてくれます。',
    },
  },
  // showButton
  {
    '050hzovx': {
      'en': 'Show More',
      'ja': 'もっと見る',
    },
  },
  // emmaExtra
  {
    'akn8xipp': {
      'en': '🧬 Personality',
      'ja': '🧬 性格',
    },
    'p238ar5p': {
      'en':
          'Emma is upbeat, curious, and full of energy. She brings the excitement of travel into every lesson, helping you feel like you’re learning on the go. Her warm and cheerful nature makes each session fun and engaging.',
      'ja':
          'エマは明るく、好奇心旺盛で、エネルギーに満ち溢れています。彼女は毎回のレッスンに旅の興奮を取り入れ、まるで移動しながら学んでいるかのような感覚を味わわせてくれます。彼女の温かく明るい性格のおかげで、毎回のセッションは楽しく、魅力的なものになります。',
    },
    '2vf5gzr2': {
      'en': '🧑‍🏫 Teaching Style',
      'ja': '🧑‍🏫 指導スタイル',
    },
    'ezm9r3b9': {
      'en':
          'Emma focuses on real-life travel scenarios and casual conversations. She’ll guide you through airports, cafes, and street markets, helping you gain confidence through repetition, expressions, and quick practical phrases.',
      'ja':
          'エマは、実際の旅行のシナリオとカジュアルな会話に焦点を当てています。空港、カフェ、ストリートマーケットなどでの会話をガイドし、繰り返し練習や表現、そして実用的なフレーズを通して自信をつけていきます。',
    },
    'rhf77462': {
      'en': '🌟 Strengths',
      'ja': '🌟 強み',
    },
    'xr0ne2x1': {
      'en':
          '• Travel English and survival phrases\n• Roleplay in real-life settings\n• Engaging and spontaneous conversations',
      'ja': '• 旅行英語とサバイバルフレーズ\n• 実際の場面でのロールプレイ\n• 魅力的で自然な会話',
    },
    'shce8xvr': {
      'en': '🎯 Best For',
      'ja': '🎯 最適な用途',
    },
    'dhd6c5to': {
      'en':
          'Learners who want to speak more naturally in travel situations and enjoy lively, playful lessons that explore culture and context.',
      'ja': '旅行の状況でより自然に会話し、文化や背景を探る活発で楽しいレッスンを楽しみたい学習者。',
    },
    'iz29vodc': {
      'en': '🎤 Voice Style',
      'ja': '🎤 声のスタイル',
    },
    'i8o9sskx': {
      'en':
          'Energetic, expressive, and friendly—like your fun travel buddy who’s always ready to explore with you.',
      'ja': '活発で、表現力豊かで、フレンドリー。いつでも一緒に探検する楽しい旅行仲間のようです。',
    },
    '8jxgjnvd': {
      'en': '💡 Fun Fact',
      'ja': '💡おもしろ事実',
    },
    'yrbycokh': {
      'en':
          'Emma loves teaching through storytelling and always finds a way to sneak in local cultural tips from around the world.',
      'ja': 'エマは物語を通して教えることが大好きで、世界中の地元の文化的なヒントをこっそり伝える方法を常に見つけています。',
    },
  },
  // michaelExtra
  {
    'atmtm0uj': {
      'en': '🧬 Personality',
      'ja': '🧬 性格',
    },
    '8yk8eqa2': {
      'en':
          'Michael is composed, articulate, and professional but never cold. He enjoys meaningful discussions, helping you grow your skills while keeping a friendly tone.',
      'ja':
          'マイケルは落ち着きがあり、明晰な話し方をし、プロフェッショナルでありながら、決して冷淡ではありません。彼は有意義な議論を楽しみ、フレンドリーな雰囲気を保ちながら、あなたのスキル向上をサポートしてくれます。',
    },
    'm3w5kw8a': {
      'en': '🧑‍🏫 Teaching Style',
      'ja': '🧑‍🏫 指導スタイル',
    },
    '3o8bzod1': {
      'en':
          'Michael structures his lessons with purpose. You’ll practice business emails, job interviews, and presentations in English. He offers targeted corrections and polished phrases to boost your confidence in professional settings.',
      'ja':
          'マイケルは目的意識を持ってレッスンを構成しています。英語でのビジネスメール、就職面接、プレゼンテーションの練習をします。的確な添削と洗練されたフレーズで、ビジネスの場で自信を高めます。',
    },
    'fyli19z5': {
      'en': '🌟 Strengths',
      'ja': '🌟 強み',
    },
    '95dax2uq': {
      'en':
          '• Business and formal English\n• Interview preparation and emails\n• Grammar, pronunciation, and clarity',
      'ja': '• ビジネス英語とフォーマル英語\n• 面接準備とメール\n• 文法、発音、明瞭さ',
    },
    '03v4wiqa': {
      'en': '🎯 Best For',
      'ja': '🎯 最適な用途',
    },
    'oq3sspqn': {
      'en':
          'Intermediate to advanced learners who want to improve their English for work or professional environments.',
      'ja': '仕事や専門的な環境で英語力を向上させたい中級から上級の学習者。',
    },
    'ahjvjd3f': {
      'en': '🎤 Voice Style',
      'ja': '🎤 声のスタイル',
    },
    '0qplssu0': {
      'en':
          'Confident, calm, and articulate—like a mentor helping you prepare for your next big opportunity.',
      'ja': '自信があり、落ち着いていて、明確に話すことができ、次の大きなチャンスに向けての準備を手伝ってくれるメンターのような存在です。',
    },
    '6tjimb61': {
      'en': '💡 Fun Fact',
      'ja': '💡おもしろ事実',
    },
    'sp01zxm0': {
      'en':
          'Michael enjoys roleplaying business meetings and often uses startup and tech topics as examples during lessons.',
      'ja':
          'マイケルはビジネスミーティングのロールプレイングを楽しんでおり、レッスン中にスタートアップやテクノロジーのトピックを例としてよく使います。',
    },
  },
  // exitPlacementPopup
  {
    '01mtio2k': {
      'en': 'Exit Placement Test',
      'ja': '出口プレースメントテスト',
    },
    'iwrccfvz': {
      'en':
          'If you leave now, your current progress will be lost. But no worries, you can always take the test again later from your profile!',
      'ja': '今すぐ退出すると、現在の進捗状況は失われます。でもご安心ください。後からいつでもプロフィールから再度テストを受けることができます！',
    },
    'b8lmwkuo': {
      'en': 'Cancel',
      'ja': 'キャンセル',
    },
    '7kuaov24': {
      'en': 'Exit Test',
      'ja': '終了テスト',
    },
  },
  // a2_elementary
  {
    'jujzb4za': {
      'en': 'Well Done!',
      'ja': 'よくやった！',
    },
    'vyk1oijv': {
      'en': 'Level:  A2 - Elementary',
      'ja': 'レベル: A2 - 初級',
    },
    'w0dnb4x0': {
      'en': '• Short Description',
      'ja': '• 簡単な説明',
    },
    'a5def6qd': {
      'en': 'Suggested chapter to start: ',
      'ja': '最初に読むのにお勧めの章:',
    },
    'riqtgpvs': {
      'en': 'Chapter X ',
      'ja': '第10章',
    },
    'zrx1hrvl': {
      'en': '-',
      'ja': '-',
    },
    'iaptnau9': {
      'en': ' Chapter Title',
      'ja': '章タイトル',
    },
  },
  // a1_beginner
  {
    '1uadgig9': {
      'en': 'Well Done!',
      'ja': 'よくやった！',
    },
    'olomicte': {
      'en': 'Level:  A1- Beginner',
      'ja': 'レベル: A1-初級',
    },
    'kavrmqcn': {
      'en': '• Short Description',
      'ja': '• 簡単な説明',
    },
    'qu94v67k': {
      'en': 'Suggested chapter to start: ',
      'ja': '最初に読むのにお勧めの章:',
    },
    'mbxpjlu2': {
      'en': 'Chapter X ',
      'ja': '第10章',
    },
    '01l6mter': {
      'en': '-',
      'ja': '-',
    },
    '9ll68bgl': {
      'en': ' Chapter Title',
      'ja': '章タイトル',
    },
  },
  // b1_intermediate
  {
    '4dgn336t': {
      'en': 'Well Done!',
      'ja': 'よくやった！',
    },
    'yguvztc7': {
      'en': 'Level:  B1 - Intermediate',
      'ja': 'レベル: B1 - 中級',
    },
    'lmrka0dy': {
      'en': '• Short Description',
      'ja': '• 簡単な説明',
    },
    'vlpsghsy': {
      'en': 'Suggested chapter to start: ',
      'ja': '最初に読むのにお勧めの章:',
    },
    'ux0viirs': {
      'en': 'Chapter X ',
      'ja': '第10章',
    },
    'x3yj1vez': {
      'en': '-',
      'ja': '-',
    },
    'josv9b5c': {
      'en': ' Chapter Title',
      'ja': '章タイトル',
    },
  },
  // b2_upperintermediate
  {
    'xnojvn4c': {
      'en': 'Well Done!',
      'ja': 'よくやった！',
    },
    'r9vb119p': {
      'en': 'Level:  B2 - Upper Intermediate',
      'ja': 'レベル: B2 - 中上級',
    },
    'mr03o9ld': {
      'en': '• Short Description',
      'ja': '• 簡単な説明',
    },
    '0f2ok5tp': {
      'en': 'Suggested chapter to start: ',
      'ja': '最初に読むのにお勧めの章:',
    },
    '7ddei6ga': {
      'en': 'Chapter X ',
      'ja': '第10章',
    },
    '3ivy4q20': {
      'en': '-',
      'ja': '-',
    },
    'pzutw57w': {
      'en': ' Chapter Title',
      'ja': '章タイトル',
    },
  },
  // c1_advanced
  {
    '3l1za0y6': {
      'en': 'Great Job!',
      'ja': '素晴らしい仕事です!',
    },
    '0hrefm5a': {
      'en': 'Level:  C1 - Advanced',
      'ja': 'レベル: C1 - 上級',
    },
    'g4ecj5bj': {
      'en': '• Short Description',
      'ja': '• 簡単な説明',
    },
    'trhmy9dt': {
      'en': 'Suggested chapter to start: ',
      'ja': '最初に読むのにお勧めの章:',
    },
    'o3b9kad3': {
      'en': 'Chapter X ',
      'ja': '第10章',
    },
    'q6u7dmr7': {
      'en': '-',
      'ja': '-',
    },
    'kko1qs3i': {
      'en': ' Chapter Title',
      'ja': '章タイトル',
    },
  },
  // c2_proficient
  {
    'akkv71c3': {
      'en': 'Great Job!',
      'ja': '素晴らしい仕事です!',
    },
    '2l6ub3q2': {
      'en': 'Level:  C2 - Proficient',
      'ja': 'レベル: C2 - 熟練',
    },
    'a9omm8pu': {
      'en': '• Short Description',
      'ja': '• 簡単な説明',
    },
    'ta17rfjo': {
      'en': 'Suggested chapter to start: ',
      'ja': '最初に読むのにお勧めの章:',
    },
    'vygqxwvc': {
      'en': 'Chapter X ',
      'ja': '第10章',
    },
    'f3hk2vgi': {
      'en': '-',
      'ja': '-',
    },
    '2ln9hgg5': {
      'en': ' Chapter Title',
      'ja': '章タイトル',
    },
  },
  // notificationButton
  {
    'xv8ph2u8': {
      'en': '1',
      'ja': '1',
    },
  },
  // emailConfirmation
  {
    'zyg9psv1': {
      'en': 'Confirmation Email Sent!',
      'ja': '確認メールを送信しました!',
    },
  },
  // warningText
  {
    'l83zbf7v': {
      'en': 'Something went wrong. Please try again.',
      'ja': '問題が発生しました。もう一度お試しください。',
    },
  },
  // passresetSuccess
  {
    '5u31aqpc': {
      'en': 'Password reset successfully!',
      'ja': 'パスワードのリセットに成功しました。',
    },
  },
  // passresetFailed
  {
    'xpslsisr': {
      'en': 'Failed to reset password. Please check',
      'ja': 'パスワードのリセットに失敗しました。ご確認ください',
    },
    'w7yaxufd': {
      'en': '\nyour internet connection and try again.',
      'ja': 'インターネット接続を確認して、もう一度お試しください。',
    },
    'gjr2tiy0': {
      'en': 'Something went wrong. Please try again.',
      'ja': '問題が発生しました。もう一度お試しください。',
    },
  },
  // createaccountSuccess
  {
    '59sbkwxe': {
      'en': 'Account created successfully!',
      'ja': 'アカウントが正常に作成されました。',
    },
  },
  // dailylimitPopup
  {
    'aq9taao0': {
      'en': '💬 Daily Limit Reached',
      'ja': '💬 1日の制限に達しました',
    },
    'm93vkmvg': {
      'en': 'You’ve used your 10-minute Free Talk for today. ',
      'ja': '今日は10分間のフリートークが終了しました。',
    },
    '44xhths2': {
      'en': 'Want to continue chatting with your AI teacher?',
      'ja': 'AI の先生とチャットを続けたいですか?',
    },
    '5gs1hqb5': {
      'en':
          'Are you sure you want to logout?\nYou can always sign back in to continue where you left off.',
      'ja': 'ログアウトしてもよろしいですか？\nいつでもサインインし直して、中断したところから再開できます。',
    },
    'xyqn7aeq': {
      'en': 'Get Unlimited Access + More with Premium!',
      'ja': 'プレミアムで無制限アクセスとその他特典をゲット！',
    },
    'issibpmk': {
      'en': '• Unlimited Free Talk sessions\n',
      'ja': '• 無制限の無料トークセッション',
    },
    'zl2bybaa': {
      'en': '• Priority conversation feedback\n',
      'ja': '• 優先会話フィードバック',
    },
    '04ddsail': {
      'en': '• Access to exclusive topics',
      'ja': '• 限定トピックへのアクセス',
    },
    'dtaj20ty': {
      'en':
          'Are you sure you want to logout?\nYou can always sign back in to continue where you left off.',
      'ja': 'ログアウトしてもよろしいですか？\nいつでもサインインし直して、中断したところから再開できます。',
    },
    '9sphzlpd': {
      'en': 'Upgrade to Premium',
      'ja': 'プレミアムにアップグレード',
    },
    'twq1n8ek': {
      'en': 'Come Back Tomorrow',
      'ja': '明日また来てね',
    },
  },
  // progressNotif
  {
    'mixfi3yn': {
      'en': 'Progress & Motivation',
      'ja': '進歩とモチベーション',
    },
    'zu77jzzh': {
      'en': 'Daily Streaks Update',
      'ja': 'デイリーストリークアップデート',
    },
    'kaa8z4jg': {
      'en': 'Keep your streaklalive with gentle nudges.',
      'ja': '優しく促して連勝記録を維持してください。',
    },
    'zn2aqdzl': {
      'en':
          'Stay on track with your learning goals with regular study reminders',
      'ja': '定期的な学習リマインダーで学習目標の達成をサポート',
    },
    'ucuaopt5': {
      'en': 'Achievement & Badge Unlocks',
      'ja': '実績とバッジのロック解除',
    },
    '5svf2huj': {
      'en': 'Be the first to know when you earn something cool!',
      'ja': '何かすごいものを獲得したら、真っ先に知らせてください!',
    },
    '18c9w9es': {
      'en': 'Get notified when new learning content is available.',
      'ja': '新しい学習コンテンツが利用可能になったときに通知を受け取ります。',
    },
  },
  // promotionNotif
  {
    '0bfikfye': {
      'en': 'Promotions & Announcements',
      'ja': 'プロモーションとお知らせ',
    },
    '1f90z94h': {
      'en': 'New Features & Updates',
      'ja': '新機能とアップデート',
    },
    '8kkgxxo8': {
      'en': 'Learn about new features, tools, or app changes.',
      'ja': '新しい機能、ツール、またはアプリの変更について学びます。',
    },
    '7he7a9i0': {
      'en':
          'Stay on track with your learning goals with regular study reminders',
      'ja': '定期的な学習リマインダーで学習目標の達成をサポート',
    },
    'p57vnjsn': {
      'en': 'Special Offers & Premium Deals',
      'ja': '特別オファーとプレミアム特典',
    },
    '9svau9as': {
      'en': 'Be notified of limited-time discounts or trials.',
      'ja': '期間限定の割引やトライアルについて通知を受け取ります。',
    },
    'hqo8f2b9': {
      'en': 'Get notified when new learning content is available.',
      'ja': '新しい学習コンテンツが利用可能になったときに通知を受け取ります。',
    },
  },
  // EmptyStateNotification
  {
    'nsiugjov': {
      'en':
          'You\'re all caught up! We\'ll let you know when there\'s something new.',
      'ja': 'すべて完了しました！新しい情報があればお知らせします。',
    },
  },
  // reviewLessonPopup
  {
    'zwudroz8': {
      'en': 'Time to review your lesson',
      'ja': 'レッスンを復習しましょう',
    },
    'etpw1aqq': {
      'en': 'Let\'s review what you\'ve learned and make it stick',
      'ja': '学んだことを復習して定着させましょう',
    },
    'oygqvvrf': {
      'en': 'Start Review',
      'ja': 'レビューを開始',
    },
  },
  // upgradePopup
  {
    'hqnhz7hz': {
      'en': 'You\'re now in Silver Class',
      'ja': 'あなたはシルバークラスにいます',
    },
    '2leamhui': {
      'en': 'Keep practicing and get back to the top!',
      'ja': '練習を続けてトップに戻りましょう！',
    },
    'jc6px58t': {
      'en': 'Continue',
      'ja': '続く',
    },
  },
  // classrankGold
  {
    '8e3h08y8': {
      'en': 'Congratulations',
      'ja': 'おめでとう',
    },
    'n5ggg6vf': {
      'en': 'You\'ve made it to Gold Class',
      'ja': 'ゴールドクラスに到達しました',
    },
    '4roei2bk': {
      'en': 'Continue',
      'ja': '続く',
    },
  },
  // saverPopup
  {
    '4d3pp6vk': {
      'en': 'Streak Freeze Available!',
      'ja': '',
    },
    'lz04pq5n': {
      'en':
          'Oh no! It looks like your streak is about to break.\nWould you like to use a Freeze to protect your streak?',
      'ja': '',
    },
    'dcd33gue': {
      'en': 'You have:  ',
      'ja': '',
    },
    'ydg1zyim': {
      'en': '1 Freeze available',
      'ja': '',
    },
    '2nww6uln': {
      'en': 'Hello World',
      'ja': '',
    },
    't6sn5i6z': {
      'en': 'Use 1 Streak Saver',
      'ja': 'キャンセル',
    },
    'g7zj0boo': {
      'en': 'Unlock with Premium',
      'ja': 'キャンセル',
    },
  },
  // classrankBronze
  {
    '7zvdm83j': {
      'en': 'Congratulations',
      'ja': 'おめでとう',
    },
    'ycde7il4': {
      'en': 'You\'ve made it to Gold Class',
      'ja': 'ゴールドクラスに到達しました',
    },
    'ektbkuga': {
      'en': 'Continue',
      'ja': '続く',
    },
  },
  // classrankTurqoise
  {
    'jtwxdy87': {
      'en': 'Congratulations',
      'ja': 'おめでとう',
    },
    'v2pauhcu': {
      'en': 'You\'ve made it to Gold Class',
      'ja': 'ゴールドクラスに到達しました',
    },
    '3zblrsit': {
      'en': 'Continue',
      'ja': '続く',
    },
  },
  // classrankGreen
  {
    'oq958sfz': {
      'en': 'Congratulations',
      'ja': 'おめでとう',
    },
    '1f1v7vl0': {
      'en': 'You\'ve made it to Gold Class',
      'ja': 'ゴールドクラスに到達しました',
    },
    '13icyr00': {
      'en': 'Continue',
      'ja': '続く',
    },
  },
  // classrankRed
  {
    '06exo6hq': {
      'en': 'Congratulations',
      'ja': 'おめでとう',
    },
    'hy1cg5t6': {
      'en': 'You\'ve made it to Gold Class',
      'ja': 'ゴールドクラスに到達しました',
    },
    'jep73qnm': {
      'en': 'Continue',
      'ja': '続く',
    },
  },
  // classrankBlack
  {
    'n42czn96': {
      'en': 'Congratulations',
      'ja': 'おめでとう',
    },
    'rjttwugo': {
      'en': 'You\'ve made it to Gold Class',
      'ja': 'ゴールドクラスに到達しました',
    },
    '8yl6z3t9': {
      'en': 'Continue',
      'ja': '続く',
    },
  },
  // premiumPopup
  {
    'tsamhkyy': {
      'en': 'Streak Freeze Available!',
      'ja': '',
    },
    'bayts8a5': {
      'en':
          'Oh no! It looks like your streak is about to break.\nWould you like to use a Freeze to protect your streak?',
      'ja': '',
    },
    'uq55x4br': {
      'en': 'You have:  ',
      'ja': '',
    },
    'tzu7vnun': {
      'en': '3 Freeze available',
      'ja': '',
    },
    'j6fy9u68': {
      'en': 'Hello World',
      'ja': '',
    },
    'zpl7wuko': {
      'en': 'Use 1 Streak Saver',
      'ja': 'キャンセル',
    },
    'rknc8c5n': {
      'en': 'Let it break',
      'ja': '',
    },
  },
  // blueLevel
  {
    'isv6qpqw': {
      'en': '11',
      'ja': '',
    },
  },
  // welcomeBack
  {
    '2f84pia5': {
      'en': 'Welcome back 田中 太郎!',
      'ja': 'おめでとう',
    },
    'py755u3j': {
      'en': 'We missed you 🎉. Ready to continue your English journey?',
      'ja': 'ゴールドクラスに到達しました',
    },
    'g9zifa2y': {
      'en': 'Continue Lesson',
      'ja': '続く',
    },
    '4td4pkbs': {
      'en': 'Explore Lessons',
      'ja': 'リセット',
    },
  },
  // followedNotif
  {
    'td4bzt1i': {
      'en': 'You just followed @user',
      'ja': 'パスワードのリセットに成功しました。',
    },
  },
  // followed
  {
    'ont35pcr': {
      'en': 'Followed',
      'ja': '',
    },
  },
  // reportPopup
  {
    'v1aualwh': {
      'en': 'Report User',
      'ja': '',
    },
    'pt90tzrz': {
      'en': 'Please tell us why you are reporting this user.',
      'ja': '今日は10分間のフリートークが終了しました。',
    },
    'r4obfgz1': {
      'en':
          'Are you sure you want to logout?\nYou can always sign back in to continue where you left off.',
      'ja': 'ログアウトしてもよろしいですか？\nいつでもサインインし直して、中断したところから再開できます。',
    },
    'y7zo12qd': {
      'en': 'Inappropriate username',
      'ja': '',
    },
    '83xbd74l': {
      'en': 'Offensive profile image',
      'ja': '',
    },
    'z5bhthgl': {
      'en': 'Cheating (unfair behavior)',
      'ja': '',
    },
    '2gb1lmy9': {
      'en': 'Other',
      'ja': '',
    },
    'xgzi9eyd': {
      'en': 'Cancel',
      'ja': 'プレミアムにアップグレード',
    },
    'j0gbsxpo': {
      'en': 'Report User',
      'ja': 'プレミアムにアップグレード',
    },
  },
  // reportedNotif
  {
    'si8pnnuf': {
      'en': 'User reported successfully',
      'ja': 'パスワードのリセットに成功しました。',
    },
  },
  // blockPopup
  {
    'pkwey5ac': {
      'en': 'Block User',
      'ja': '',
    },
    '24cptd6m': {
      'en':
          'Are you sure you want to block this user? They will no longer be able to message or interact with you.',
      'ja': '今日は10分間のフリートークが終了しました。',
    },
    'd0w8bem1': {
      'en':
          'Are you sure you want to logout?\nYou can always sign back in to continue where you left off.',
      'ja': 'ログアウトしてもよろしいですか？\nいつでもサインインし直して、中断したところから再開できます。',
    },
    'itx3cdo9': {
      'en': 'Cancel',
      'ja': 'プレミアムにアップグレード',
    },
    'm1y4fadw': {
      'en': 'Confirm',
      'ja': 'プレミアムにアップグレード',
    },
  },
  // unblockUser
  {
    'h0jalsj1': {
      'en': 'Unblock User',
      'ja': '',
    },
    'dk0j5a1z': {
      'en': 'Are you sure you want to unblock this user?',
      'ja': '今日は10分間のフリートークが終了しました。',
    },
    'tiaft4v5': {
      'en':
          'Are you sure you want to logout?\nYou can always sign back in to continue where you left off.',
      'ja': 'ログアウトしてもよろしいですか？\nいつでもサインインし直して、中断したところから再開できます。',
    },
    '3fv0lrxl': {
      'en': 'Cancel',
      'ja': 'プレミアムにアップグレード',
    },
    'xi5gk6nd': {
      'en': 'Confirm',
      'ja': 'プレミアムにアップグレード',
    },
  },
  // noresultSearch
  {
    'rit64jge': {
      'en':
          'No results found for “qefhejqogh”. \nPlease try a different keyword.',
      'ja': '',
    },
  },
  // silverLevel
  {
    'um6vpkx3': {
      'en': '1',
      'ja': '',
    },
  },
  // greenLevel
  {
    'mh4j44qf': {
      'en': '21',
      'ja': '',
    },
  },
  // orangeLevel
  {
    'kzv3c1a1': {
      'en': '41',
      'ja': '',
    },
  },
  // redLevel
  {
    'zvtg20mq': {
      'en': '71',
      'ja': '',
    },
  },
  // purpleLevel
  {
    '843zmebx': {
      'en': '101',
      'ja': '',
    },
  },
  // Miscellaneous
  {
    'pihfb4sr': {
      'en': 'We’d like to ask for your permission to use your camera',
      'ja': '',
    },
    '4wktom0z': {
      'en': 'We’d like to ask for your permission to open your photo library',
      'ja': '',
    },
    'p0mcut5e': {
      'en': 'We’d like to ask for your permission to access your microphone',
      'ja': '',
    },
    'j5g8ufx3': {
      'en': 'We’d like to ask for your permission to use your camera',
      'ja': 'カメラの使用許可をお願いいたします',
    },
    '4lfv71v3': {
      'en': 'We’d like to ask for your permission to send you notifications',
      'ja': '通知を送信する許可をお願いします',
    },
    'klm5taq8': {
      'en': 'We’d like to ask for your permission to open your photo library',
      'ja': '写真ライブラリを開く許可をお願いします',
    },
    '1omu8xrl': {
      'en': 'We’d like to ask for your permission to access your microphone',
      'ja': 'マイクにアクセスする許可をお願いします',
    },
    'vtv26nn1': {
      'en': '',
      'ja': '',
    },
    'x2ymzw2o': {
      'en': '',
      'ja': '',
    },
    'iq3kjee5': {
      'en': '',
      'ja': '',
    },
    'abh2grov': {
      'en': '',
      'ja': '',
    },
    'xb6vqxjz': {
      'en': '',
      'ja': '',
    },
    'vuzyjaru': {
      'en': '',
      'ja': '',
    },
    'h9l8ujbc': {
      'en': '',
      'ja': '',
    },
    'efytz4eb': {
      'en': '',
      'ja': '',
    },
    't11jgk8r': {
      'en': '',
      'ja': '',
    },
    'y1g2vz4r': {
      'en': '',
      'ja': '',
    },
    '5rl3dab4': {
      'en': '',
      'ja': '',
    },
    '7jq95vln': {
      'en': '',
      'ja': '',
    },
    'y0esq2ia': {
      'en': '',
      'ja': '',
    },
    'f01oji6p': {
      'en': '',
      'ja': '',
    },
    'a54mknkk': {
      'en': '',
      'ja': '',
    },
    '892wey60': {
      'en': '',
      'ja': '',
    },
    'yz0z0yv5': {
      'en': '',
      'ja': '',
    },
    '5pos9n9p': {
      'en': '',
      'ja': '',
    },
    'o6z6k2e6': {
      'en': '',
      'ja': '',
    },
    '3jrrl9m2': {
      'en': '',
      'ja': '',
    },
    'nlea2asb': {
      'en': '',
      'ja': '',
    },
    '5iuw8gqo': {
      'en': '',
      'ja': '',
    },
    'qfjexksq': {
      'en': '',
      'ja': '',
    },
    'zup4bogw': {
      'en': '',
      'ja': '',
    },
    'kpb53lpx': {
      'en': '',
      'ja': '',
    },
  },
].reduce((a, b) => a..addAll(b));
