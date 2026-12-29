// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'QuizMaster';

  @override
  String get welcomeBack => 'Welcome back 👋';

  @override
  String get dailyChallenge => 'DAILY CHALLENGE';

  @override
  String get readyToTest => 'Ready to test your Flutter skills?';

  @override
  String quickMeta(int count, int seconds) {
    return '$count multiple-choice questions • ${seconds}s countdown';
  }

  @override
  String get startQuickQuiz => 'Start Quick Quiz';

  @override
  String get quizzesTaken => 'Quizzes Taken';

  @override
  String get avgScore => 'Avg. Score';

  @override
  String get chooseCategory => 'Choose Category';

  @override
  String get seeHistory => 'See history';

  @override
  String questionsShort(int count) {
    return '$count Qs';
  }

  @override
  String minShort(int count) {
    return '$count min';
  }

  @override
  String get navHome => 'Home';

  @override
  String get navQuick => 'Quick';

  @override
  String get navHistory => 'History';

  @override
  String get navSettings => 'Settings';

  @override
  String questionOf(int current, int total) {
    return 'Question $current of $total';
  }

  @override
  String progressPct(int percent) {
    return 'Progress $percent%';
  }

  @override
  String get autoSubmits => 'Auto-submits at 00:00';

  @override
  String get multipleChoice => 'Multiple Choice';

  @override
  String get previous => 'Previous';

  @override
  String get nextQuestion => 'Next Question';

  @override
  String get submitQuiz => 'Submit Quiz';

  @override
  String get submitTitle => 'Submit quiz?';

  @override
  String get submitBodyAll => 'You have answered all questions. Submit now?';

  @override
  String submitBodyUnanswered(int count) {
    return '$count question(s) are unanswered and will count as skipped.';
  }

  @override
  String get cancel => 'Cancel';

  @override
  String get submit => 'Submit';

  @override
  String get exitTitle => 'Exit Quiz';

  @override
  String get confirm => 'Confirm';

  @override
  String get exitBody => 'Your current progress will be lost. Leave quiz?';

  @override
  String get quit => 'Quit';

  @override
  String get keepGoing => 'Keep going';

  @override
  String get flagForReview => 'Flag question';

  @override
  String get unflag => 'Remove flag';

  @override
  String get questionPalette => 'Questions';

  @override
  String get timeUp => 'Time is up! Quiz auto-submitted.';

  @override
  String get quizComplete => 'Quiz Complete';

  @override
  String get passedMsg => 'Well done!';

  @override
  String get keepPracticing => 'Keep Practicing!';

  @override
  String scoreOf(int correct, int total) {
    return '$correct / $total Score';
  }

  @override
  String get timeTaken => 'Time Taken:';

  @override
  String secondsShort(int count) {
    return '${count}s';
  }

  @override
  String get correct => 'Correct';

  @override
  String get wrong => 'Wrong';

  @override
  String get skipped => 'Skipped';

  @override
  String get reviewAnswers => 'Review Answers';

  @override
  String get retakeQuiz => 'Retake Quiz';

  @override
  String get backHome => 'Back to Home';

  @override
  String get answerReview => 'Answer Review';

  @override
  String correctCount(int correct, int total) {
    return '$correct/$total Correct';
  }

  @override
  String questionN(int n) {
    return 'Question $n';
  }

  @override
  String get badgeCorrect => 'Correct';

  @override
  String get badgeIncorrect => 'Incorrect';

  @override
  String get badgeSkipped => 'Skipped';

  @override
  String get explanation => 'Explanation:';

  @override
  String get notAnswered => 'You did not answer this question.';

  @override
  String get filterAll => 'All';

  @override
  String get quizHistory => 'Quiz History';

  @override
  String get savedLocally => 'Saved locally on this device';

  @override
  String get clearHistory => 'Clear History';

  @override
  String get clearHistoryBody =>
      'Delete all saved quiz results? This cannot be undone.';

  @override
  String get delete => 'Delete';

  @override
  String get deleteOneBody => 'Delete this result?';

  @override
  String get noHistoryTitle => 'No quizzes yet';

  @override
  String get noHistoryBody =>
      'Finish a quiz and your result will show up here.';

  @override
  String get passed => 'Passed';

  @override
  String get failed => 'Failed';

  @override
  String get settings => 'Settings';

  @override
  String get appearance => 'Appearance';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get language => 'Language';

  @override
  String get loadError => 'Could not load quizzes.';

  @override
  String get retry => 'Retry';

  @override
  String get notFound => 'Result not found';
}
