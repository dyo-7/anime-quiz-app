import 'dart:async';
import 'dart:math';
import 'package:material_ui/material_ui.dart';
import '../l10n/app_strings.dart';
import '../models/category_model.dart';
import '../models/question_model.dart';
import '../models/quiz_result.dart';
import '../services/ad_service.dart';
import '../services/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/animated_background.dart';
import '../widgets/answer_button.dart';
import '../widgets/coin_badge.dart';
import '../widgets/feedback_overlay.dart';
import '../widgets/timer_ring.dart';
import 'result_screen.dart';

class QuizScreen extends StatefulWidget {
  final AppState appState;
  final QuizCategory category;
  final QuestionDifficulty difficulty;
  final List<AnimeQuestion> questions;
  final bool isDailyChallenge;

  const QuizScreen({
    super.key,
    required this.appState,
    required this.category,
    required this.difficulty,
    required this.questions,
    this.isDailyChallenge = false,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> with TickerProviderStateMixin {
  static const int _tickMs = 100;
  static const Duration _autoNextDelay = Duration(seconds: 1);

  double get _maxQuestionSeconds => widget.difficulty.timerSeconds;
  int get _scoreMultiplier => widget.difficulty.scoreMultiplier;

  int _currentIndex = 0;
  late double _remainingSeconds = widget.difficulty.timerSeconds;
  Timer? _timer;
  Timer? _autoNextTimer;
  bool _isPausedForDialog = false;

  bool _answered = false;
  bool _timedOut = false;
  int? _selectedOptionIndex;
  final Set<int> _eliminatedOptions = {};
  bool _usedFiftyFiftyOnQuestion = false;

  int _correctAnswers = 0;
  int _skippedQuestions = 0;
  int _earnedCoins = 0;
  int _currentStreak = 0;
  int _maxStreak = 0;
  int _totalScore = 0;
  int _lastGainCoins = 0;
  int _lastGainScore = 0;

  late final AnimationController _confettiController;
  late final AnimationController _shakeController;
  late final Animation<double> _shakeOffset;

  AnimeQuestion get _question => widget.questions[_currentIndex];
  bool get _isLastQuestion => _currentIndex >= widget.questions.length - 1;

  @override
  void initState() {
    super.initState();
    _remainingSeconds = _maxQuestionSeconds;
    _confettiController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 950),
    );
    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 420),
    );
    _shakeOffset = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0, end: -10), weight: 1),
      TweenSequenceItem(tween: Tween(begin: -10, end: 10), weight: 2),
      TweenSequenceItem(tween: Tween(begin: 10, end: -7), weight: 2),
      TweenSequenceItem(tween: Tween(begin: -7, end: 7), weight: 2),
      TweenSequenceItem(tween: Tween(begin: 7, end: 0), weight: 1),
    ]).animate(
      CurvedAnimation(parent: _shakeController, curve: Curves.easeOut),
    );

    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _autoNextTimer?.cancel();
    _confettiController.dispose();
    _shakeController.dispose();
    super.dispose();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(milliseconds: _tickMs), (timer) {
      if (!mounted || _answered || _isPausedForDialog) return;
      final next = _remainingSeconds - (_tickMs / 1000.0);
      if (next <= 0) {
        timer.cancel();
        _handleTimeout();
      } else {
        setState(() => _remainingSeconds = next);
      }
    });
  }

  void _scheduleAutoNext() {
    _autoNextTimer?.cancel();
    _autoNextTimer = Timer(_autoNextDelay, () {
      if (!mounted || _isPausedForDialog) return;
      _goToNextQuestion();
    });
  }

  void _handleTimeout() {
    setState(() {
      _remainingSeconds = 0;
      _answered = true;
      _timedOut = true;
      _selectedOptionIndex = null;
      _currentStreak = 0;
      _lastGainCoins = 0;
      _lastGainScore = 0;
    });
    _shakeController.forward(from: 0);
    _scheduleAutoNext();
  }

  void _selectAnswer(int index) {
    if (_answered || _eliminatedOptions.contains(index)) return;
    _timer?.cancel();

    final isCorrect = index == _question.correctIndex;
    int gainedCoins = 0;
    int gainedScore = 0;

    if (isCorrect) {
      _correctAnswers += 1;
      _currentStreak += 1;
      if (_currentStreak > _maxStreak) _maxStreak = _currentStreak;

      final speedBonus = (_remainingSeconds / _maxQuestionSeconds * 10).round();
      final streakBonus = (_currentStreak - 1) * 3;
      gainedCoins =
          (_question.difficulty.baseCoins + speedBonus + streakBonus) *
              (widget.isDailyChallenge ? 2 : 1);

      // Double earned points on Hard difficulty (10s timer)
      gainedScore =
          (100 + (_remainingSeconds.ceil() * 10) + (streakBonus * 5)) *
              _scoreMultiplier;

      _earnedCoins += gainedCoins;
      _totalScore += gainedScore;
      _confettiController.forward(from: 0);
    } else {
      _currentStreak = 0;
      _shakeController.forward(from: 0);
    }

    setState(() {
      _answered = true;
      _timedOut = false;
      _selectedOptionIndex = index;
      _lastGainCoins = gainedCoins;
      _lastGainScore = gainedScore;
    });

    // Automatically move to the next question after 1 second
    _scheduleAutoNext();
  }

  Future<void> _useFiftyFifty() async {
    final s = AppStrings.of(context);
    if (_answered) {
      _showToast(s.answerFirstOrWait);
      return;
    }
    if (_usedFiftyFiftyOnQuestion) {
      _showToast(s.lifelineAlreadyUsed);
      return;
    }

    setState(() => _isPausedForDialog = true);
    final earned = await AdService.showRewardedAd(
      context,
      rewardLabel: s.removeTwo,
    );
    if (!mounted) return;
    setState(() => _isPausedForDialog = false);

    if (earned) {
      final wrongIndices = [0, 1, 2, 3]
          .where((i) => i != _question.correctIndex)
          .toList()
        ..shuffle(Random());
      setState(() {
        _eliminatedOptions.addAll(wrongIndices.take(2));
        _usedFiftyFiftyOnQuestion = true;
      });
      _showToast(s.removedTwoSnack);
    }
  }

  Future<void> _useSkipQuestion() async {
    final s = AppStrings.of(context);
    if (_answered) {
      _showToast(s.answerFirstOrWait);
      return;
    }

    setState(() => _isPausedForDialog = true);
    final earned = await AdService.showRewardedAd(
      context,
      rewardLabel: s.skipQuestion,
    );
    if (!mounted) return;
    setState(() => _isPausedForDialog = false);

    if (earned) {
      _skippedQuestions += 1;
      _showToast(s.skippedSnack);
      _goToNextQuestion();
    }
  }

  void _showToast(String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(milliseconds: 1400),
      ),
    );
  }

  Future<void> _goToNextQuestion() async {
    _autoNextTimer?.cancel();
    if (_isLastQuestion) {
      _timer?.cancel();
      final dailyBonus = widget.isDailyChallenge &&
              !widget.appState.isDailyChallengeCompletedToday
          ? 100
          : 0;

      await widget.appState.recordQuizResult(
        score: _totalScore,
        correctAnswers: _correctAnswers,
        earnedCoins: _earnedCoins + dailyBonus,
        isDailyChallenge: widget.isDailyChallenge,
      );

      if (!mounted) return;
      final result = QuizResult(
        category: widget.category,
        difficulty: widget.difficulty,
        isDailyChallenge: widget.isDailyChallenge,
        totalQuestions: widget.questions.length,
        correctAnswers: _correctAnswers,
        skippedQuestions: _skippedQuestions,
        earnedCoins: _earnedCoins,
        dailyBonusCoins: dailyBonus,
        maxStreak: _maxStreak,
        totalScore: _totalScore,
      );
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(
          builder: (_) => ResultScreen(
            appState: widget.appState,
            result: result,
          ),
        ),
      );
      return;
    }

    setState(() {
      _currentIndex += 1;
      _remainingSeconds = _maxQuestionSeconds;
      _answered = false;
      _timedOut = false;
      _selectedOptionIndex = null;
      _eliminatedOptions.clear();
      _usedFiftyFiftyOnQuestion = false;
      _lastGainCoins = 0;
      _lastGainScore = 0;
    });
    _startTimer();
  }

  Future<bool> _confirmExit() async {
    final s = AppStrings.of(context);
    _autoNextTimer?.cancel();
    setState(() => _isPausedForDialog = true);
    final shouldLeave = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(s.exitQuizTitle),
        content: Text(s.exitQuizMsg),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(s.stay),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.crimsonWrong,
              foregroundColor: Colors.white,
            ),
            child: Text(s.leave),
          ),
        ],
      ),
    );
    if (mounted && !(shouldLeave ?? false)) {
      setState(() => _isPausedForDialog = false);
      if (_answered) {
        _scheduleAutoNext();
      }
    }
    return shouldLeave ?? false;
  }

  AnswerVisualState _visualStateFor(int index) {
    if (!_answered) {
      return _eliminatedOptions.contains(index)
          ? AnswerVisualState.eliminated
          : AnswerVisualState.idle;
    }
    if (index == _question.correctIndex) {
      return AnswerVisualState.correct;
    }
    if (index == _selectedOptionIndex) {
      return AnswerVisualState.wrong;
    }
    return AnswerVisualState.dimmed;
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    final isArabic = widget.appState.isArabic;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final options = _question.options(isArabic);
    final progress = (_currentIndex + 1) / widget.questions.length;
    final isCorrect =
        _answered && !_timedOut && _selectedOptionIndex == _question.correctIndex;
    final isHardMode = widget.difficulty == QuestionDifficulty.hard;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final leave = await _confirmExit();
        if (leave && context.mounted) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        body: AnimatedAmbientBackground(
          accentColors: [
            _question.accentColor,
            AppColors.primaryViolet,
            AppColors.neonCyan,
          ],
          child: Stack(
            children: [
              // Subtle screen edge tint on feedback
              if (_answered)
                Positioned.fill(
                  child: IgnorePointer(
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          radius: 1.2,
                          colors: [
                            Colors.transparent,
                            (isCorrect
                                    ? AppColors.emeraldCorrect
                                    : AppColors.crimsonWrong)
                                .withValues(alpha: 0.16),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

              SafeArea(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 560),
                    child: Column(
                      children: [
                        // Top bar: Exit | Progress | Coins
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 10, 16, 8),
                          child: Row(
                            children: [
                              IconButton(
                                onPressed: () async {
                                  final leave = await _confirmExit();
                                  if (leave && context.mounted) {
                                    Navigator.of(context).pop();
                                  }
                                },
                                style: IconButton.styleFrom(
                                  backgroundColor: isDark
                                      ? AppColors.darkSurfaceElevated
                                      : AppColors.lightSurfaceElevated,
                                ),
                                icon: const Icon(Icons.close_rounded, size: 20),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      s.questionCounter(
                                        _currentIndex + 1,
                                        widget.questions.length,
                                      ),
                                      style: const TextStyle(
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(10),
                                      child: LinearProgressIndicator(
                                        value: progress,
                                        minHeight: 7,
                                        backgroundColor: isDark
                                            ? Colors.white
                                                .withValues(alpha: 0.1)
                                            : Colors.black
                                                .withValues(alpha: 0.08),
                                        valueColor:
                                            const AlwaysStoppedAnimation<Color>(
                                          AppColors.neonCyan,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 12),
                              CoinBadge(
                                coins: widget.appState.coins + _earnedCoins,
                                compact: true,
                              ),
                            ],
                          ),
                        ),

                        // Scrollable content
                        Expanded(
                          child: SingleChildScrollView(
                            padding: const EdgeInsets.fromLTRB(20, 6, 20, 18),
                            child: AnimatedBuilder(
                              animation: _shakeOffset,
                              builder: (context, child) {
                                return Transform.translate(
                                  offset: Offset(_shakeOffset.value, 0),
                                  child: child,
                                );
                              },
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  // Timer & Meta Row
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      if (_currentStreak >= 2)
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 6,
                                          ),
                                          decoration: BoxDecoration(
                                            gradient: AppColors.dailyGradient,
                                            borderRadius:
                                                BorderRadius.circular(16),
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              const Icon(
                                                Icons
                                                    .local_fire_department_rounded,
                                                color: Colors.white,
                                                size: 16,
                                              ),
                                              const SizedBox(width: 4),
                                              Text(
                                                'x$_currentStreak',
                                                style: const TextStyle(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.w900,
                                                  fontSize: 13,
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                      else if (isHardMode)
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 6,
                                          ),
                                          decoration: BoxDecoration(
                                            gradient: AppColors.dailyGradient,
                                            borderRadius:
                                                BorderRadius.circular(16),
                                          ),
                                          child: const Text(
                                            '2x PTS',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.w900,
                                              fontSize: 11,
                                            ),
                                          ),
                                        )
                                      else if (widget.isDailyChallenge)
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 6,
                                          ),
                                          decoration: BoxDecoration(
                                            color: AppColors.sakuraPink
                                                .withValues(alpha: 0.18),
                                            borderRadius:
                                                BorderRadius.circular(16),
                                            border: Border.all(
                                              color: AppColors.sakuraPink
                                                  .withValues(alpha: 0.55),
                                            ),
                                          ),
                                          child: const Text(
                                            '2x DAILY',
                                            style: TextStyle(
                                              color: AppColors.sakuraPink,
                                              fontWeight: FontWeight.w900,
                                              fontSize: 11,
                                            ),
                                          ),
                                        )
                                      else
                                        const SizedBox(width: 48),
                                      TimerRing(
                                        remainingSeconds: _remainingSeconds,
                                        totalSeconds: _maxQuestionSeconds,
                                        isPaused:
                                            _isPausedForDialog || _answered,
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 6,
                                        ),
                                        decoration: BoxDecoration(
                                          color: widget.difficulty.color
                                              .withValues(alpha: 0.16),
                                          borderRadius:
                                              BorderRadius.circular(16),
                                          border: Border.all(
                                            color: widget.difficulty.color
                                                .withValues(alpha: 0.5),
                                          ),
                                        ),
                                        child: Text(
                                          widget.difficulty.label(s),
                                          style: TextStyle(
                                            color: widget.difficulty.color,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 16),

                                  // Question Card
                                  AnimatedSwitcher(
                                    duration: const Duration(milliseconds: 240),
                                    child: Container(
                                      key: ValueKey(_question.id),
                                      width: double.infinity,
                                      padding: const EdgeInsets.all(22),
                                      decoration: BoxDecoration(
                                        color: isDark
                                            ? AppColors.darkSurface
                                                .withValues(alpha: 0.94)
                                            : AppColors.lightSurface,
                                        borderRadius: BorderRadius.circular(26),
                                        border: Border.all(
                                          color: _answered
                                              ? (isCorrect
                                                  ? AppColors.emeraldCorrect
                                                  : AppColors.crimsonWrong)
                                              : _question.accentColor
                                                  .withValues(alpha: 0.5),
                                          width: _answered ? 2 : 1.4,
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: (_answered
                                                    ? (isCorrect
                                                        ? AppColors
                                                            .emeraldCorrect
                                                        : AppColors
                                                            .crimsonWrong)
                                                    : _question.accentColor)
                                                .withValues(alpha: 0.18),
                                            blurRadius: 22,
                                            offset: const Offset(0, 8),
                                          ),
                                        ],
                                      ),
                                      child: Column(
                                        children: [
                                          // Anime title chip
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 12,
                                              vertical: 5,
                                            ),
                                            decoration: BoxDecoration(
                                              color: _question.accentColor
                                                  .withValues(alpha: 0.16),
                                              borderRadius:
                                                  BorderRadius.circular(18),
                                            ),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Icon(
                                                  _question.icon,
                                                  size: 15,
                                                  color: _question.accentColor,
                                                ),
                                                const SizedBox(width: 6),
                                                Text(
                                                  _question
                                                      .animeTitle(isArabic),
                                                  style: TextStyle(
                                                    fontSize: 12.5,
                                                    fontWeight: FontWeight.w800,
                                                    color:
                                                        _question.accentColor,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(height: 16),
                                          Text(
                                            _question.questionText(isArabic),
                                            textAlign: TextAlign.center,
                                            style: Theme.of(context)
                                                .textTheme
                                                .headlineSmall
                                                ?.copyWith(
                                                  fontSize: 20,
                                                  height: 1.45,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 18),

                                  // 4 Answer Buttons
                                  for (var i = 0; i < 4; i++) ...[
                                    AnswerButton(
                                      prefix: s.optionLetters[i],
                                      text: options[i],
                                      state: _visualStateFor(i),
                                      onTap: () => _selectAnswer(i),
                                    ),
                                    const SizedBox(height: 11),
                                  ],

                                  // Auto-next Feedback Banner (1s transition)
                                  if (_answered) ...[
                                    const SizedBox(height: 4),
                                    Container(
                                      padding: const EdgeInsets.all(14),
                                      decoration: BoxDecoration(
                                        color: (isCorrect
                                                ? AppColors.emeraldCorrect
                                                : AppColors.crimsonWrong)
                                            .withValues(alpha: 0.14),
                                        borderRadius: BorderRadius.circular(18),
                                        border: Border.all(
                                          color: (isCorrect
                                                  ? AppColors.emeraldCorrect
                                                  : AppColors.crimsonWrong)
                                              .withValues(alpha: 0.55),
                                        ),
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Icon(
                                                isCorrect
                                                    ? Icons.celebration_rounded
                                                    : (_timedOut
                                                        ? Icons
                                                            .timer_off_rounded
                                                        : Icons
                                                            .sentiment_dissatisfied_rounded),
                                                color: isCorrect
                                                    ? AppColors.emeraldCorrect
                                                    : AppColors.crimsonWrong,
                                                size: 21,
                                              ),
                                              const SizedBox(width: 8),
                                              Expanded(
                                                child: Text(
                                                  isCorrect
                                                      ? s.correctTitle
                                                      : (_timedOut
                                                          ? s.timeUpTitle
                                                          : s.wrongTitle),
                                                  style: TextStyle(
                                                    fontSize: 15.5,
                                                    fontWeight: FontWeight.w900,
                                                    color: isCorrect
                                                        ? AppColors
                                                            .emeraldCorrect
                                                        : AppColors
                                                            .crimsonWrong,
                                                  ),
                                                ),
                                              ),
                                              if (isCorrect)
                                                Container(
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                    horizontal: 9,
                                                    vertical: 3,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    gradient:
                                                        AppColors.goldGradient,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            14),
                                                  ),
                                                  child: Text(
                                                    '+$_lastGainScore ${s.points} • +$_lastGainCoins',
                                                    style: const TextStyle(
                                                      fontSize: 11.5,
                                                      fontWeight:
                                                          FontWeight.w900,
                                                      color: Color(0xFF2B1C00),
                                                    ),
                                                  ),
                                                ),
                                            ],
                                          ),
                                          const SizedBox(height: 8),
                                          TweenAnimationBuilder<double>(
                                            key: ValueKey('auto_${_question.id}'),
                                            tween: Tween(begin: 1.0, end: 0.0),
                                            duration: _autoNextDelay,
                                            builder: (context, value, _) {
                                              return ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(6),
                                                child: LinearProgressIndicator(
                                                  value: value,
                                                  minHeight: 4,
                                                  backgroundColor: Colors.white
                                                      .withValues(alpha: 0.12),
                                                  valueColor:
                                                      AlwaysStoppedAnimation<
                                                          Color>(
                                                    isCorrect
                                                        ? AppColors
                                                            .emeraldCorrect
                                                        : AppColors
                                                            .crimsonWrong,
                                                  ),
                                                ),
                                              );
                                            },
                                          ),
                                          const SizedBox(height: 5),
                                          Text(
                                            s.autoNextHint,
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyMedium
                                                ?.copyWith(fontSize: 11.5),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ),
                        ),

                        // Bottom Lifelines Bar (AdMob Rewarded Ads)
                        if (!_answered)
                          Container(
                            padding: const EdgeInsets.fromLTRB(20, 10, 20, 16),
                            decoration: BoxDecoration(
                              color: isDark
                                  ? AppColors.darkBackground
                                      .withValues(alpha: 0.85)
                                  : AppColors.lightBackground
                                      .withValues(alpha: 0.92),
                              border: Border(
                                top: BorderSide(
                                  color: isDark
                                      ? AppColors.darkBorder
                                          .withValues(alpha: 0.6)
                                      : AppColors.lightBorder,
                                ),
                              ),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: _LifelineButton(
                                    icon: Icons.filter_2_rounded,
                                    label: s.removeTwo,
                                    badgeText: s.adBadge,
                                    accentColor: AppColors.neonCyan,
                                    disabled: _usedFiftyFiftyOnQuestion,
                                    onTap: _useFiftyFifty,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: _LifelineButton(
                                    icon: Icons.fast_forward_rounded,
                                    label: s.skipQuestion,
                                    badgeText: s.adBadge,
                                    accentColor: AppColors.amberGold,
                                    disabled: false,
                                    onTap: _useSkipQuestion,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),

              // Celebratory Confetti Particle Burst
              Positioned.fill(
                child: ConfettiBurstOverlay(progress: _confettiController),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LifelineButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final String badgeText;
  final Color accentColor;
  final bool disabled;
  final VoidCallback onTap;

  const _LifelineButton({
    required this.icon,
    required this.label,
    required this.badgeText,
    required this.accentColor,
    required this.disabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Opacity(
      opacity: disabled ? 0.42 : 1.0,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: Ink(
            height: 52,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: isDark
                  ? AppColors.darkSurfaceElevated
                  : AppColors.lightSurface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: accentColor.withValues(alpha: 0.55),
                width: 1.3,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: accentColor, size: 19),
                const SizedBox(width: 7),
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w800,
                      color: isDark
                          ? AppColors.textDarkPrimary
                          : AppColors.textLightPrimary,
                    ),
                  ),
                ),
                const SizedBox(width: 7),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: accentColor.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.play_arrow_rounded,
                        size: 11,
                        color: accentColor,
                      ),
                      Text(
                        badgeText,
                        style: TextStyle(
                          fontSize: 9.5,
                          fontWeight: FontWeight.w900,
                          color: accentColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
