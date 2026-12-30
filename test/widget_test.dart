import 'package:anime_quiz_app/app.dart';
import 'package:anime_quiz_app/data/questions_database.dart';
import 'package:anime_quiz_app/models/category_model.dart';
import 'package:anime_quiz_app/models/question_model.dart';
import 'package:anime_quiz_app/services/app_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  test('Internal database has 80 valid balanced bilingual anime questions', () {
    const questions = QuestionsDatabase.allQuestions;
    expect(questions.length, 80);

    expect(
      QuestionsDatabase.countForCategory(QuizCategory.famousAnime),
      27,
    );
    expect(
      QuestionsDatabase.countForCategory(QuizCategory.guessCharacter),
      27,
    );
    expect(
      QuestionsDatabase.countForCategory(QuizCategory.completeQuote),
      26,
    );

    expect(QuestionsDatabase.countForDifficulty(QuestionDifficulty.easy), 26);
    expect(
      QuestionsDatabase.countForDifficulty(QuestionDifficulty.medium),
      28,
    );
    expect(QuestionsDatabase.countForDifficulty(QuestionDifficulty.hard), 26);

    final ids = questions.map((q) => q.id).toSet();
    expect(ids.length, 80);

    for (final q in questions) {
      expect(q.optionsAr.length, 4, reason: '${q.id} optionsAr');
      expect(q.optionsEn.length, 4, reason: '${q.id} optionsEn');
      expect(q.correctIndex, inInclusiveRange(0, 3), reason: q.id);
      expect(q.questionAr.trim().isNotEmpty, isTrue, reason: q.id);
      expect(q.questionEn.trim().isNotEmpty, isTrue, reason: q.id);
    }

    // Verify difficulty timers & Hard 2x multiplier
    expect(QuestionDifficulty.easy.timerSeconds, 20.0);
    expect(QuestionDifficulty.easy.scoreMultiplier, 1);
    expect(QuestionDifficulty.medium.timerSeconds, 15.0);
    expect(QuestionDifficulty.medium.scoreMultiplier, 1);
    expect(QuestionDifficulty.hard.timerSeconds, 10.0);
    expect(QuestionDifficulty.hard.scoreMultiplier, 2);

    // Every category + difficulty has at least 8 questions
    for (final cat in [
      QuizCategory.famousAnime,
      QuizCategory.guessCharacter,
      QuizCategory.completeQuote,
    ]) {
      for (final diff in QuestionDifficulty.values) {
        expect(
          QuestionsDatabase.getByCategory(cat, difficulty: diff).length,
          greaterThanOrEqualTo(8),
          reason: '$cat x $diff',
        );
      }
    }

    expect(
      QuestionsDatabase.getDailyChallengeQuestions(
        difficulty: QuestionDifficulty.hard,
      ).length,
      5,
    );
  });

  testWidgets(
      'Home screen renders Arabic dark mode, toggles to English, and shows difficulty picker',
      (tester) async {
    final appState = AppState();
    await tester.pumpWidget(OtakuQuestApp(appState: appState));
    await tester.pumpAndSettle();

    // Default is Arabic & dark mode
    expect(appState.isDarkMode, isTrue);
    expect(appState.isArabic, isTrue);
    expect(find.text('أوتاكو كويست'), findsOneWidget);
    expect(find.text('80'), findsOneWidget);
    expect(find.text('ابدأ اللعب'), findsOneWidget);
    expect(find.text('التحدي اليومي'), findsOneWidget);

    // Toggle to English
    await tester.tap(find.text('EN'));
    await tester.pumpAndSettle();

    expect(appState.isArabic, isFalse);
    expect(find.text('OtakuQuest'), findsOneWidget);
    expect(find.text('Start Playing'), findsOneWidget);
    expect(find.text('Daily Challenge'), findsOneWidget);

    // Navigate to Categories
    await tester.tap(find.text('Start Playing'));
    await tester.pumpAndSettle();

    expect(find.text('Choose Category'), findsOneWidget);
    expect(find.text('Choose Difficulty'), findsOneWidget);
    expect(find.text('Easy'), findsOneWidget);
    expect(find.text('Medium'), findsOneWidget);
    expect(find.text('Hard'), findsOneWidget);
    expect(find.text('Famous Anime'), findsOneWidget);
    expect(find.text('Guess the Character'), findsOneWidget);
    expect(find.text('Complete the Quote'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Mixed Challenge'), 200);
    expect(find.text('Mixed Challenge'), findsOneWidget);
  });

  testWidgets(
      'Hard difficulty sets 10s timer with 2x PTS and auto-advances after 1 second',
      (tester) async {
    final appState = AppState();
    await tester.pumpWidget(OtakuQuestApp(appState: appState));
    await tester.pumpAndSettle();

    // Tap Daily Challenge to open difficulty picker sheet
    final dailyBtn = find.text('التحدي اليومي');
    await tester.ensureVisible(dailyBtn);
    await tester.pumpAndSettle();
    await tester.tap(dailyBtn);
    await tester.pumpAndSettle();

    // Choose Hard (10s • 2x points)
    expect(find.text('اختر مستوى الصعوبة'), findsOneWidget);
    await tester.tap(find.text('صعب'));
    await tester.pumpAndSettle();
    expect(find.text('نقاط مضاعفة 2x'), findsOneWidget);

    // Start round
    await tester.tap(find.text('ابدأ الجولة'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    // Verify 10s timer, 2x PTS badge, and lifelines
    expect(find.text('سؤال 1 من 5'), findsOneWidget);
    expect(find.text('10'), findsOneWidget);
    expect(find.text('2x PTS'), findsOneWidget);
    expect(find.text('حذف إجابتين'), findsOneWidget);
    expect(find.text('تخطي السؤال'), findsOneWidget);

    // Tap the first option (prefix 'أ')
    final optA = find.text('أ');
    await tester.ensureVisible(optA);
    await tester.tap(optA);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 250));

    // Auto-next feedback indicator visible immediately (no manual Next button)
    expect(find.text('انتقال تلقائي خلال ثانية...'), findsOneWidget);
    expect(find.text('السؤال التالي'), findsNothing);

    // Wait for 1-second auto-next transition
    await tester.pump(const Duration(milliseconds: 850));
    await tester.pump(const Duration(milliseconds: 250));

    expect(find.text('سؤال 2 من 5'), findsOneWidget);

    // Open AdMob dialog via Skip lifeline and verify placeholder opens
    final skipBtn = find.text('تخطي السؤال');
    await tester.ensureVisible(skipBtn);
    await tester.tap(skipBtn);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 250));

    expect(find.text('إعلان مكافأة (AdMob)'), findsOneWidget);

    // Close dialog cleanly before test ends so no timers leak
    await tester.tap(find.byIcon(Icons.close_rounded).last);
    await tester.pumpAndSettle();
  });
}
