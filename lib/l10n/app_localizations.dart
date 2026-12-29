import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_bn.dart';
import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';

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
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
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
    Locale('bn'),
    Locale('en'),
    Locale('hi'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'QuizMaster'**
  String get appName;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back 👋'**
  String get welcomeBack;

  /// No description provided for @dailyChallenge.
  ///
  /// In en, this message translates to:
  /// **'DAILY CHALLENGE'**
  String get dailyChallenge;

  /// No description provided for @readyToTest.
  ///
  /// In en, this message translates to:
  /// **'Ready to test your Flutter skills?'**
  String get readyToTest;

  /// No description provided for @quickMeta.
  ///
  /// In en, this message translates to:
  /// **'{count} multiple-choice questions • {seconds}s countdown'**
  String quickMeta(int count, int seconds);

  /// No description provided for @startQuickQuiz.
  ///
  /// In en, this message translates to:
  /// **'Start Quick Quiz'**
  String get startQuickQuiz;

  /// No description provided for @quizzesTaken.
  ///
  /// In en, this message translates to:
  /// **'Quizzes Taken'**
  String get quizzesTaken;

  /// No description provided for @avgScore.
  ///
  /// In en, this message translates to:
  /// **'Avg. Score'**
  String get avgScore;

  /// No description provided for @chooseCategory.
  ///
  /// In en, this message translates to:
  /// **'Choose Category'**
  String get chooseCategory;

  /// No description provided for @seeHistory.
  ///
  /// In en, this message translates to:
  /// **'See history'**
  String get seeHistory;

  /// No description provided for @questionsShort.
  ///
  /// In en, this message translates to:
  /// **'{count} Qs'**
  String questionsShort(int count);

  /// No description provided for @minShort.
  ///
  /// In en, this message translates to:
  /// **'{count} min'**
  String minShort(int count);

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navQuick.
  ///
  /// In en, this message translates to:
  /// **'Quick'**
  String get navQuick;

  /// No description provided for @navHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get navHistory;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @questionOf.
  ///
  /// In en, this message translates to:
  /// **'Question {current} of {total}'**
  String questionOf(int current, int total);

  /// No description provided for @progressPct.
  ///
  /// In en, this message translates to:
  /// **'Progress {percent}%'**
  String progressPct(int percent);

  /// No description provided for @autoSubmits.
  ///
  /// In en, this message translates to:
  /// **'Auto-submits at 00:00'**
  String get autoSubmits;

  /// No description provided for @multipleChoice.
  ///
  /// In en, this message translates to:
  /// **'Multiple Choice'**
  String get multipleChoice;

  /// No description provided for @previous.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previous;

  /// No description provided for @nextQuestion.
  ///
  /// In en, this message translates to:
  /// **'Next Question'**
  String get nextQuestion;

  /// No description provided for @submitQuiz.
  ///
  /// In en, this message translates to:
  /// **'Submit Quiz'**
  String get submitQuiz;

  /// No description provided for @submitTitle.
  ///
  /// In en, this message translates to:
  /// **'Submit quiz?'**
  String get submitTitle;

  /// No description provided for @submitBodyAll.
  ///
  /// In en, this message translates to:
  /// **'You have answered all questions. Submit now?'**
  String get submitBodyAll;

  /// No description provided for @submitBodyUnanswered.
  ///
  /// In en, this message translates to:
  /// **'{count} question(s) are unanswered and will count as skipped.'**
  String submitBodyUnanswered(int count);

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @exitTitle.
  ///
  /// In en, this message translates to:
  /// **'Exit Quiz'**
  String get exitTitle;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @exitBody.
  ///
  /// In en, this message translates to:
  /// **'Your current progress will be lost. Leave quiz?'**
  String get exitBody;

  /// No description provided for @quit.
  ///
  /// In en, this message translates to:
  /// **'Quit'**
  String get quit;

  /// No description provided for @keepGoing.
  ///
  /// In en, this message translates to:
  /// **'Keep going'**
  String get keepGoing;

  /// No description provided for @flagForReview.
  ///
  /// In en, this message translates to:
  /// **'Flag question'**
  String get flagForReview;

  /// No description provided for @unflag.
  ///
  /// In en, this message translates to:
  /// **'Remove flag'**
  String get unflag;

  /// No description provided for @questionPalette.
  ///
  /// In en, this message translates to:
  /// **'Questions'**
  String get questionPalette;

  /// No description provided for @timeUp.
  ///
  /// In en, this message translates to:
  /// **'Time is up! Quiz auto-submitted.'**
  String get timeUp;

  /// No description provided for @quizComplete.
  ///
  /// In en, this message translates to:
  /// **'Quiz Complete'**
  String get quizComplete;

  /// No description provided for @passedMsg.
  ///
  /// In en, this message translates to:
  /// **'Well done!'**
  String get passedMsg;

  /// No description provided for @keepPracticing.
  ///
  /// In en, this message translates to:
  /// **'Keep Practicing!'**
  String get keepPracticing;

  /// No description provided for @scoreOf.
  ///
  /// In en, this message translates to:
  /// **'{correct} / {total} Score'**
  String scoreOf(int correct, int total);

  /// No description provided for @timeTaken.
  ///
  /// In en, this message translates to:
  /// **'Time Taken:'**
  String get timeTaken;

  /// No description provided for @secondsShort.
  ///
  /// In en, this message translates to:
  /// **'{count}s'**
  String secondsShort(int count);

  /// No description provided for @correct.
  ///
  /// In en, this message translates to:
  /// **'Correct'**
  String get correct;

  /// No description provided for @wrong.
  ///
  /// In en, this message translates to:
  /// **'Wrong'**
  String get wrong;

  /// No description provided for @skipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get skipped;

  /// No description provided for @reviewAnswers.
  ///
  /// In en, this message translates to:
  /// **'Review Answers'**
  String get reviewAnswers;

  /// No description provided for @retakeQuiz.
  ///
  /// In en, this message translates to:
  /// **'Retake Quiz'**
  String get retakeQuiz;

  /// No description provided for @backHome.
  ///
  /// In en, this message translates to:
  /// **'Back to Home'**
  String get backHome;

  /// No description provided for @answerReview.
  ///
  /// In en, this message translates to:
  /// **'Answer Review'**
  String get answerReview;

  /// No description provided for @correctCount.
  ///
  /// In en, this message translates to:
  /// **'{correct}/{total} Correct'**
  String correctCount(int correct, int total);

  /// No description provided for @questionN.
  ///
  /// In en, this message translates to:
  /// **'Question {n}'**
  String questionN(int n);

  /// No description provided for @badgeCorrect.
  ///
  /// In en, this message translates to:
  /// **'Correct'**
  String get badgeCorrect;

  /// No description provided for @badgeIncorrect.
  ///
  /// In en, this message translates to:
  /// **'Incorrect'**
  String get badgeIncorrect;

  /// No description provided for @badgeSkipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get badgeSkipped;

  /// No description provided for @explanation.
  ///
  /// In en, this message translates to:
  /// **'Explanation:'**
  String get explanation;

  /// No description provided for @notAnswered.
  ///
  /// In en, this message translates to:
  /// **'You did not answer this question.'**
  String get notAnswered;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @quizHistory.
  ///
  /// In en, this message translates to:
  /// **'Quiz History'**
  String get quizHistory;

  /// No description provided for @savedLocally.
  ///
  /// In en, this message translates to:
  /// **'Saved locally on this device'**
  String get savedLocally;

  /// No description provided for @clearHistory.
  ///
  /// In en, this message translates to:
  /// **'Clear History'**
  String get clearHistory;

  /// No description provided for @clearHistoryBody.
  ///
  /// In en, this message translates to:
  /// **'Delete all saved quiz results? This cannot be undone.'**
  String get clearHistoryBody;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @deleteOneBody.
  ///
  /// In en, this message translates to:
  /// **'Delete this result?'**
  String get deleteOneBody;

  /// No description provided for @noHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'No quizzes yet'**
  String get noHistoryTitle;

  /// No description provided for @noHistoryBody.
  ///
  /// In en, this message translates to:
  /// **'Finish a quiz and your result will show up here.'**
  String get noHistoryBody;

  /// No description provided for @passed.
  ///
  /// In en, this message translates to:
  /// **'Passed'**
  String get passed;

  /// No description provided for @failed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get failed;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @loadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load quizzes.'**
  String get loadError;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @notFound.
  ///
  /// In en, this message translates to:
  /// **'Result not found'**
  String get notFound;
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
      <String>['bn', 'en', 'hi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'bn':
      return AppLocalizationsBn();
    case 'en':
      return AppLocalizationsEn();
    case 'hi':
      return AppLocalizationsHi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
