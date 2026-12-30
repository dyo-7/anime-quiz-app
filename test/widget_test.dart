import 'package:anime_quiz_app/app.dart';
import 'package:anime_quiz_app/data/questions_database.dart';
import 'package:anime_quiz_app/models/category_model.dart';
import 'package:anime_quiz_app/services/app_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  test('Internal database has 20 valid bilingual anime questions', () {
    const questions = QuestionsDatabase.allQuestions;
    expect(questions.length, 20);

    expect(
      QuestionsDatabase.countForCategory(QuizCategory.famousAnime),
      7,
    );
    expect(
      QuestionsDatabase.countForCategory(QuizCategory.guessCharacter),
      7,
    );
    expect(
      QuestionsDatabase.countForCategory(QuizCategory.completeQuote),
      6,
    );

    final ids = questions.map((q) => q.id).toSet();
    expect(ids.length, 20);

    for (final q in questions) {
      expect(q.optionsAr.length, 4);
      expect(q.optionsEn.length, 4);
      expect(q.correctIndex, inInclusiveRange(0, 3));
      expect(q.questionAr.trim().isNotEmpty, isTrue);
      expect(q.questionEn.trim().isNotEmpty, isTrue);
    }

    expect(QuestionsDatabase.getDailyChallengeQuestions().length, 5);
  });

  testWidgets('Home screen renders Arabic dark mode and toggles to English', (
    tester,
  ) async {
    final appState = AppState();
    await tester.pumpWidget(OtakuQuestApp(appState: appState));
    await tester.pumpAndSettle();

    // Default is Arabic & dark mode
    expect(appState.isDarkMode, isTrue);
    expect(appState.isArabic, isTrue);
    expect(find.text('أوتاكو كويست'), findsOneWidget);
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
    expect(find.text('Famous Anime'), findsOneWidget);
    expect(find.text('Guess the Character'), findsOneWidget);
    expect(find.text('Complete the Quote'), findsOneWidget);
    expect(find.text('Mixed Challenge'), findsOneWidget);
  });

  testWidgets('Quiz screen displays timer, options, and handles answering', (
    tester,
  ) async {
    final appState = AppState();
    await tester.pumpWidget(OtakuQuestApp(appState: appState));
    await tester.pumpAndSettle();

    // Start Daily Challenge (5 questions)
    final dailyBtn = find.text('التحدي اليومي');
    await tester.ensureVisible(dailyBtn);
    await tester.pumpAndSettle();
    await tester.tap(dailyBtn);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    // Lifelines & question counter visible
    expect(find.text('سؤال 1 من 5'), findsOneWidget);
    expect(find.text('حذف إجابتين'), findsOneWidget);
    expect(find.text('تخطي السؤال'), findsOneWidget);

    // Tap the first option (prefix 'أ')
    final optA = find.text('أ');
    await tester.ensureVisible(optA);
    await tester.tap(optA);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));

    // Next button should appear after answering
    final nextBtn = find.text('السؤال التالي');
    await tester.ensureVisible(nextBtn);
    expect(nextBtn, findsOneWidget);

    // Tap Next Question
    await tester.tap(nextBtn);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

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
