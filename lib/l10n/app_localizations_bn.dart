// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appName => 'কুইজমাস্টার';

  @override
  String get welcomeBack => 'আবার স্বাগতম 👋';

  @override
  String get dailyChallenge => 'দৈনিক চ্যালেঞ্জ';

  @override
  String get readyToTest => 'আপনার ফ্লাটার দক্ষতা যাচাই করতে প্রস্তুত?';

  @override
  String quickMeta(int count, int seconds) {
    return '$countটি বহুনির্বাচনী প্রশ্ন • $seconds সেকেন্ড কাউন্টডাউন';
  }

  @override
  String get startQuickQuiz => 'কুইক কুইজ শুরু করুন';

  @override
  String get quizzesTaken => 'দেওয়া কুইজ';

  @override
  String get avgScore => 'গড় স্কোর';

  @override
  String get chooseCategory => 'বিভাগ বেছে নিন';

  @override
  String get seeHistory => 'ইতিহাস দেখুন';

  @override
  String questionsShort(int count) {
    return '$countটি প্রশ্ন';
  }

  @override
  String minShort(int count) {
    return '$count মিনিট';
  }

  @override
  String get navHome => 'হোম';

  @override
  String get navQuick => 'কুইক';

  @override
  String get navHistory => 'ইতিহাস';

  @override
  String get navSettings => 'সেটিংস';

  @override
  String questionOf(int current, int total) {
    return 'প্রশ্ন $current / $total';
  }

  @override
  String progressPct(int percent) {
    return 'অগ্রগতি $percent%';
  }

  @override
  String get autoSubmits => '00:00-এ স্বয়ংক্রিয়ভাবে জমা হবে';

  @override
  String get multipleChoice => 'বহুনির্বাচনী';

  @override
  String get previous => 'আগের';

  @override
  String get nextQuestion => 'পরের প্রশ্ন';

  @override
  String get submitQuiz => 'কুইজ জমা দিন';

  @override
  String get submitTitle => 'কুইজ জমা দেবেন?';

  @override
  String get submitBodyAll =>
      'আপনি সব প্রশ্নের উত্তর দিয়েছেন। এখনই জমা দেবেন?';

  @override
  String submitBodyUnanswered(int count) {
    return '$countটি প্রশ্নের উত্তর দেওয়া হয়নি, সেগুলো বাদ হিসেবে গণ্য হবে।';
  }

  @override
  String get cancel => 'বাতিল';

  @override
  String get submit => 'জমা দিন';

  @override
  String get exitTitle => 'কুইজ থেকে বের হবেন';

  @override
  String get confirm => 'নিশ্চিত করুন';

  @override
  String get exitBody =>
      'আপনার বর্তমান অগ্রগতি হারিয়ে যাবে। কুইজ ছেড়ে যাবেন?';

  @override
  String get quit => 'ছেড়ে দিন';

  @override
  String get keepGoing => 'চালিয়ে যান';

  @override
  String get flagForReview => 'প্রশ্নে পতাকা দিন';

  @override
  String get unflag => 'পতাকা সরান';

  @override
  String get questionPalette => 'প্রশ্নসমূহ';

  @override
  String get timeUp => 'সময় শেষ! কুইজ স্বয়ংক্রিয়ভাবে জমা হয়েছে।';

  @override
  String get quizComplete => 'কুইজ সম্পন্ন';

  @override
  String get passedMsg => 'দারুণ!';

  @override
  String get keepPracticing => 'অনুশীলন চালিয়ে যান!';

  @override
  String scoreOf(int correct, int total) {
    return '$correct / $total স্কোর';
  }

  @override
  String get timeTaken => 'সময় লেগেছে:';

  @override
  String secondsShort(int count) {
    return '$count সে.';
  }

  @override
  String get correct => 'সঠিক';

  @override
  String get wrong => 'ভুল';

  @override
  String get skipped => 'বাদ';

  @override
  String get reviewAnswers => 'উত্তর পর্যালোচনা';

  @override
  String get retakeQuiz => 'আবার কুইজ দিন';

  @override
  String get backHome => 'হোমে ফিরুন';

  @override
  String get answerReview => 'উত্তর পর্যালোচনা';

  @override
  String correctCount(int correct, int total) {
    return '$correct/$total সঠিক';
  }

  @override
  String questionN(int n) {
    return 'প্রশ্ন $n';
  }

  @override
  String get badgeCorrect => 'সঠিক';

  @override
  String get badgeIncorrect => 'ভুল';

  @override
  String get badgeSkipped => 'বাদ';

  @override
  String get explanation => 'ব্যাখ্যা:';

  @override
  String get notAnswered => 'আপনি এই প্রশ্নের উত্তর দেননি।';

  @override
  String get filterAll => 'সব';

  @override
  String get quizHistory => 'কুইজের ইতিহাস';

  @override
  String get savedLocally => 'এই ডিভাইসে সংরক্ষিত';

  @override
  String get clearHistory => 'ইতিহাস মুছুন';

  @override
  String get clearHistoryBody =>
      'সব সংরক্ষিত ফলাফল মুছে ফেলবেন? এটি ফেরানো যাবে না।';

  @override
  String get delete => 'মুছুন';

  @override
  String get deleteOneBody => 'এই ফলাফল মুছবেন?';

  @override
  String get noHistoryTitle => 'এখনো কোনো কুইজ নেই';

  @override
  String get noHistoryBody =>
      'একটি কুইজ শেষ করুন, আপনার ফলাফল এখানে দেখা যাবে।';

  @override
  String get passed => 'উত্তীর্ণ';

  @override
  String get failed => 'অনুত্তীর্ণ';

  @override
  String get settings => 'সেটিংস';

  @override
  String get appearance => 'চেহারা';

  @override
  String get themeSystem => 'সিস্টেম';

  @override
  String get themeLight => 'লাইট';

  @override
  String get themeDark => 'ডার্ক';

  @override
  String get language => 'ভাষা';

  @override
  String get loadError => 'কুইজ লোড করা যায়নি।';

  @override
  String get retry => 'আবার চেষ্টা করুন';

  @override
  String get notFound => 'ফলাফল পাওয়া যায়নি';
}
