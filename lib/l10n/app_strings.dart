import 'package:material_ui/material_ui.dart';

/// Complete bilingual (Arabic / English) strings map with instant locale switching.
class AppStrings {
  final Locale locale;

  const AppStrings(this.locale);

  bool get isArabic => locale.languageCode == 'ar';

  static AppStrings of(BuildContext context) {
    final locale = Localizations.localeOf(context);
    return AppStrings(locale);
  }

  String _pick(String ar, String en) => isArabic ? ar : en;

  // App identity
  String get appName => _pick('أوتاكو كويست', 'OtakuQuest');
  String get appTagline => _pick(
    'اختبر معرفتك بعالم الأنمي وتحدَّ الأبطال!',
    'Test your anime knowledge & challenge the legends!',
  );
  String get appBadge => _pick('تحدي الأنمي', 'ANIME QUIZ');

  // Common
  String get points => _pick('نقطة', 'PTS');
  String get coins => _pick('عملة', 'Coins');
  String get bestScore => _pick('أفضل نتيجة', 'Best Score');
  String get streak => _pick('سلسلة الفوز', 'Streak');
  String get questionsCount => _pick('أسئلة', 'Questions');
  String get back => _pick('رجوع', 'Back');
  String get close => _pick('إغلاق', 'Close');
  String get cancel => _pick('إلغاء', 'Cancel');
  String get secondsShort => _pick('ث', 's');

  // Home screen
  String get startPlaying => _pick('ابدأ اللعب', 'Start Playing');
  String get startPlayingSub => _pick(
    'اختر التصنيف المفضل وابدأ المغامرة',
    'Pick a category and start the adventure',
  );
  String get dailyChallenge => _pick('التحدي اليومي', 'Daily Challenge');
  String get dailyChallengeSub => _pick(
    '5 أسئلة سريعة بمكافأة مضاعفة 2x!',
    '5 quick questions with 2x coin bonus!',
  );
  String get dailyCompleted => _pick('مكتمل اليوم ✓', 'Completed Today ✓');
  String get dailyBonusBadge => _pick('+100 عملة', '+100 Coins');
  String get freeCoinsAd => _pick('شاهد إعلان (+50 عملة)', 'Watch Ad (+50 Coins)');
  String get freeCoinsEarned => _pick(
    'حصلت على +50 عملة مكافأة!',
    'You earned +50 bonus coins!',
  );
  String get totalQuestionsLabel => _pick('سؤال جاهز', 'Questions');
  String get answeredCorrectly => _pick('إجابة صحيحة', 'Correct');

  // Categories
  String get chooseCategory => _pick('اختر التصنيف', 'Choose Category');
  String get chooseCategorySub => _pick(
    'كل جولة تمنحك نقاطاً وعملات إضافية حسب سرعتك',
    'Earn bonus coins based on your answer speed',
  );
  String get catAllTitle => _pick('تحدي شامل', 'Mixed Challenge');
  String get catAllSub => _pick(
    'مزيج متنوع من جميع الأسئلة (80 سؤالاً)',
    'All 80 diverse anime questions combined',
  );
  String get catFamousTitle => _pick('أنميات شهيرة', 'Famous Anime');
  String get catFamousSub => _pick(
    'أسئلة مشوقة حول أشهر الأعمال والاستوديوهات',
    'Iconic series, arcs, powers & worlds',
  );
  String get catCharacterTitle => _pick('خمن الشخصية', 'Guess the Character');
  String get catCharacterSub => _pick(
    'اكتشف البطل أو الشرير من الوصف والتلميح',
    'Identify heroes & villains from their clues',
  );
  String get catQuoteTitle => _pick('أكمل المقولة', 'Complete the Quote');
  String get catQuoteSub => _pick(
    'أكمل أشهر الاقتباسات الخالدة في عالم الأنمي',
    'Finish legendary lines from classic anime',
  );

  // Difficulty
  String get chooseDifficulty => _pick('اختر مستوى الصعوبة', 'Choose Difficulty');
  String get easy => _pick('سهل', 'Easy');
  String get medium => _pick('متوسط', 'Medium');
  String get hard => _pick('صعب', 'Hard');
  String get easyTimerDesc => _pick('20 ثانية للسؤال', '20s per question');
  String get mediumTimerDesc => _pick('15 ثانية للسؤال', '15s per question');
  String get hardTimerDesc => _pick('10 ثوانٍ • نقاط 2x', '10s • 2x points');
  String get doublePointsBadge => _pick('نقاط مضاعفة 2x', '2x Points');
  String get startRound => _pick('ابدأ الجولة', 'Start Round');
  String get autoNextHint =>
      _pick('انتقال تلقائي خلال ثانية...', 'Next question in 1s...');
  String get difficultyAllLabel => _pick('جميع الأسئلة', 'All');

  // Gameplay
  String questionCounter(int current, int total) =>
      isArabic ? 'سؤال $current من $total' : 'Question $current of $total';
  String get correctTitle => _pick('إجابة رائعة!', 'Awesome!');
  String get wrongTitle => _pick('إجابة خاطئة', 'Wrong Answer');
  String get timeUpTitle => _pick('انتهى الوقت!', "Time's Up!");
  String get nextQuestion => _pick('السؤال التالي', 'Next Question');
  String get seeResults => _pick('عرض النتيجة', 'See Results');
  String get exitQuizTitle => _pick('مغادرة التحدي؟', 'Leave Quiz?');
  String get exitQuizMsg => _pick(
    'سيتم فقدان تقدمك في هذه الجولة الحالية.',
    'Your progress in this round will be lost.',
  );
  String get leave => _pick('مغادرة', 'Leave');
  String get stay => _pick('متابعة', 'Stay');

  // Lifelines / AdMob
  String get removeTwo => _pick('حذف إجابتين', '50/50');
  String get skipQuestion => _pick('تخطي السؤال', 'Skip');
  String get adBadge => _pick('إعلان', 'AD');
  String get adDialogTitle => _pick('إعلان مكافأة (AdMob)', 'Rewarded Ad (AdMob)');
  String get adDialogSubtitle => _pick(
    'مكان مخصص لإعلانات Google AdMob — شاهد الإعلان للحصول على المساعدة',
    'Dedicated Google AdMob slot — watch to unlock your lifeline',
  );
  String get adPlaying => _pick('جاري تشغيل الإعلان...', 'Playing rewarded ad...');
  String get adPlaceholderNote => _pick(
    'معاينة تجريبية: استبدل AdService بمعرّفات AdMob الحقيقية للنشر',
    'Demo preview: plug in your real AdMob IDs in AdService for production',
  );
  String get claimReward => _pick('استلام المساعدة', 'Claim Reward');
  String get claimCoins => _pick('استلام +50 عملة', 'Claim +50 Coins');
  String get lifelineAlreadyUsed => _pick(
    'تم استخدام هذه المساعدة في هذا السؤال',
    'Already used on this question',
  );
  String get answerFirstOrWait => _pick(
    'لا يمكن استخدام المساعدة بعد الإجابة',
    'Unavailable after answering',
  );
  String get skippedSnack => _pick(
    'تم تخطي السؤال بنجاح!',
    'Question skipped successfully!',
  );
  String get removedTwoSnack => _pick(
    'تم حذف إجابتين خاطئتين!',
    'Two wrong answers removed!',
  );

  // Results
  String get resultPerfect => _pick('أسطورة الأنمي!', 'Anime Legend!');
  String get resultGreat => _pick('أداء مذهل!', 'Amazing Job!');
  String get resultGood => _pick('جيد جداً!', 'Well Done!');
  String get resultKeepTrying => _pick('استمر بالمحاولة!', 'Keep Watching!');
  String get resultSummary => _pick('ملخص التحدي', 'Round Summary');
  String get accuracy => _pick('الدقة', 'Accuracy');
  String get earnedCoins => _pick('العملات المكتسبة', 'Coins Earned');
  String get dailyBonusEarned => _pick('مكافأة اليوم', 'Daily Bonus');
  String get maxStreakLabel => _pick('أطول سلسلة', 'Best Streak');
  String get playAgain => _pick('العب مجدداً', 'Play Again');
  String get chooseAnother => _pick('تصنيف آخر', 'Categories');
  String get backHome => _pick('الرئيسية', 'Home');

  // Option prefixes
  List<String> get optionLetters =>
      isArabic ? const ['أ', 'ب', 'ج', 'د'] : const ['A', 'B', 'C', 'D'];
}
