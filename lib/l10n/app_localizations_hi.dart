// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appName => 'क्विज़मास्टर';

  @override
  String get welcomeBack => 'वापसी पर स्वागत है 👋';

  @override
  String get dailyChallenge => 'दैनिक चुनौती';

  @override
  String get readyToTest => 'अपने फ्लटर कौशल को परखने के लिए तैयार हैं?';

  @override
  String quickMeta(int count, int seconds) {
    return '$count बहुविकल्पीय प्रश्न • $seconds सेकंड काउंटडाउन';
  }

  @override
  String get startQuickQuiz => 'क्विक क्विज़ शुरू करें';

  @override
  String get quizzesTaken => 'दिए गए क्विज़';

  @override
  String get avgScore => 'औसत स्कोर';

  @override
  String get chooseCategory => 'श्रेणी चुनें';

  @override
  String get seeHistory => 'इतिहास देखें';

  @override
  String questionsShort(int count) {
    return '$count प्रश्न';
  }

  @override
  String minShort(int count) {
    return '$count मिनट';
  }

  @override
  String get navHome => 'होम';

  @override
  String get navQuick => 'क्विक';

  @override
  String get navHistory => 'इतिहास';

  @override
  String get navSettings => 'सेटिंग्स';

  @override
  String questionOf(int current, int total) {
    return 'प्रश्न $current / $total';
  }

  @override
  String progressPct(int percent) {
    return 'प्रगति $percent%';
  }

  @override
  String get autoSubmits => '00:00 पर स्वतः जमा होगा';

  @override
  String get multipleChoice => 'बहुविकल्पीय';

  @override
  String get previous => 'पिछला';

  @override
  String get nextQuestion => 'अगला प्रश्न';

  @override
  String get submitQuiz => 'क्विज़ जमा करें';

  @override
  String get submitTitle => 'क्विज़ जमा करें?';

  @override
  String get submitBodyAll =>
      'आपने सभी प्रश्नों के उत्तर दे दिए हैं। अभी जमा करें?';

  @override
  String submitBodyUnanswered(int count) {
    return '$count प्रश्न अनुत्तरित हैं और छोड़े गए गिने जाएंगे।';
  }

  @override
  String get cancel => 'रद्द करें';

  @override
  String get submit => 'जमा करें';

  @override
  String get exitTitle => 'क्विज़ से बाहर निकलें';

  @override
  String get confirm => 'पुष्टि करें';

  @override
  String get exitBody => 'आपकी मौजूदा प्रगति खो जाएगी। क्विज़ छोड़ें?';

  @override
  String get quit => 'छोड़ें';

  @override
  String get keepGoing => 'जारी रखें';

  @override
  String get flagForReview => 'प्रश्न पर निशान लगाएं';

  @override
  String get unflag => 'निशान हटाएं';

  @override
  String get questionPalette => 'प्रश्न';

  @override
  String get timeUp => 'समय समाप्त! क्विज़ अपने-आप जमा हो गया।';

  @override
  String get quizComplete => 'क्विज़ पूरा हुआ';

  @override
  String get passedMsg => 'बहुत बढ़िया!';

  @override
  String get keepPracticing => 'अभ्यास जारी रखें!';

  @override
  String scoreOf(int correct, int total) {
    return '$correct / $total स्कोर';
  }

  @override
  String get timeTaken => 'लिया गया समय:';

  @override
  String secondsShort(int count) {
    return '$count से.';
  }

  @override
  String get correct => 'सही';

  @override
  String get wrong => 'गलत';

  @override
  String get skipped => 'छोड़े गए';

  @override
  String get reviewAnswers => 'उत्तर देखें';

  @override
  String get retakeQuiz => 'क्विज़ दोबारा दें';

  @override
  String get backHome => 'होम पर वापस जाएं';

  @override
  String get answerReview => 'उत्तर समीक्षा';

  @override
  String correctCount(int correct, int total) {
    return '$correct/$total सही';
  }

  @override
  String questionN(int n) {
    return 'प्रश्न $n';
  }

  @override
  String get badgeCorrect => 'सही';

  @override
  String get badgeIncorrect => 'गलत';

  @override
  String get badgeSkipped => 'छोड़ा गया';

  @override
  String get explanation => 'व्याख्या:';

  @override
  String get notAnswered => 'आपने इस प्रश्न का उत्तर नहीं दिया।';

  @override
  String get filterAll => 'सभी';

  @override
  String get quizHistory => 'क्विज़ इतिहास';

  @override
  String get savedLocally => 'इस डिवाइस पर सहेजा गया';

  @override
  String get clearHistory => 'इतिहास मिटाएं';

  @override
  String get clearHistoryBody =>
      'सभी सहेजे गए परिणाम हटाएं? इसे वापस नहीं किया जा सकता।';

  @override
  String get delete => 'हटाएं';

  @override
  String get deleteOneBody => 'यह परिणाम हटाएं?';

  @override
  String get noHistoryTitle => 'अभी कोई क्विज़ नहीं';

  @override
  String get noHistoryBody => 'कोई क्विज़ पूरा करें, आपका परिणाम यहाँ दिखेगा।';

  @override
  String get passed => 'उत्तीर्ण';

  @override
  String get failed => 'अनुत्तीर्ण';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get appearance => 'दिखावट';

  @override
  String get themeSystem => 'सिस्टम';

  @override
  String get themeLight => 'लाइट';

  @override
  String get themeDark => 'डार्क';

  @override
  String get language => 'भाषा';

  @override
  String get loadError => 'क्विज़ लोड नहीं हो सके।';

  @override
  String get retry => 'पुनः प्रयास करें';

  @override
  String get notFound => 'परिणाम नहीं मिला';
}
