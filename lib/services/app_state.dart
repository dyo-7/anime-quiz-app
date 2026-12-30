import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/question_model.dart';

/// Manages app-wide persistent state:
/// language (AR/EN), theme mode (dark default), difficulty, coins, best score, streak, and daily challenge status.
class AppState extends ChangeNotifier {
  static const _kLanguageKey = 'language_code';
  static const _kDarkModeKey = 'is_dark_mode';
  static const _kDifficultyKey = 'preferred_difficulty';
  static const _kCoinsKey = 'coins_balance';
  static const _kBestScoreKey = 'best_score';
  static const _kTotalCorrectKey = 'total_correct';
  static const _kDailyDateKey = 'last_daily_date';
  static const _kDailyStreakKey = 'daily_streak';

  SharedPreferences? _prefs;

  Locale _locale = const Locale('ar');
  bool _isDarkMode = true;
  QuestionDifficulty _preferredDifficulty = QuestionDifficulty.medium;
  int _coins = 120;
  int _bestScore = 0;
  int _totalCorrect = 0;
  String _lastDailyDate = '';
  int _dailyStreak = 0;

  Locale get locale => _locale;
  bool get isArabic => _locale.languageCode == 'ar';
  bool get isDarkMode => _isDarkMode;
  QuestionDifficulty get preferredDifficulty => _preferredDifficulty;
  int get coins => _coins;
  int get bestScore => _bestScore;
  int get totalCorrect => _totalCorrect;
  int get dailyStreak => _dailyStreak;

  String get _todayKey {
    final now = DateTime.now();
    return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }

  bool get isDailyChallengeCompletedToday => _lastDailyDate == _todayKey;

  Future<void> init() async {
    try {
      _prefs = await SharedPreferences.getInstance();
      final savedLang = _prefs?.getString(_kLanguageKey);
      if (savedLang == 'en' || savedLang == 'ar') {
        _locale = Locale(savedLang!);
      }
      _isDarkMode = _prefs?.getBool(_kDarkModeKey) ?? true;
      final savedDiff = _prefs?.getString(_kDifficultyKey);
      if (savedDiff == QuestionDifficulty.easy.name) {
        _preferredDifficulty = QuestionDifficulty.easy;
      } else if (savedDiff == QuestionDifficulty.hard.name) {
        _preferredDifficulty = QuestionDifficulty.hard;
      } else if (savedDiff == QuestionDifficulty.medium.name) {
        _preferredDifficulty = QuestionDifficulty.medium;
      }
      _coins = _prefs?.getInt(_kCoinsKey) ?? 120;
      _bestScore = _prefs?.getInt(_kBestScoreKey) ?? 0;
      _totalCorrect = _prefs?.getInt(_kTotalCorrectKey) ?? 0;
      _lastDailyDate = _prefs?.getString(_kDailyDateKey) ?? '';
      _dailyStreak = _prefs?.getInt(_kDailyStreakKey) ?? 0;
      notifyListeners();
    } catch (_) {
      // Gracefully keep defaults if platform storage is unavailable (e.g. tests).
    }
  }

  Future<void> setDifficulty(QuestionDifficulty difficulty) async {
    if (_preferredDifficulty == difficulty) return;
    _preferredDifficulty = difficulty;
    notifyListeners();
    await _prefs?.setString(_kDifficultyKey, difficulty.name);
  }

  Future<void> setLanguage(String code) async {
    if (code != 'ar' && code != 'en') return;
    if (_locale.languageCode == code) return;
    _locale = Locale(code);
    notifyListeners();
    await _prefs?.setString(_kLanguageKey, code);
  }

  Future<void> toggleLanguage() async {
    await setLanguage(isArabic ? 'en' : 'ar');
  }

  Future<void> toggleThemeMode() async {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
    await _prefs?.setBool(_kDarkModeKey, _isDarkMode);
  }

  Future<void> addCoins(int amount) async {
    if (amount <= 0) return;
    _coins += amount;
    notifyListeners();
    await _prefs?.setInt(_kCoinsKey, _coins);
  }

  Future<void> recordQuizResult({
    required int score,
    required int correctAnswers,
    required int earnedCoins,
    required bool isDailyChallenge,
  }) async {
    _coins += earnedCoins;
    _totalCorrect += correctAnswers;
    if (score > _bestScore) {
      _bestScore = score;
    }

    if (isDailyChallenge && !isDailyChallengeCompletedToday) {
      final yesterday = DateTime.now().subtract(const Duration(days: 1));
      final yesterdayKey =
          '${yesterday.year}-${yesterday.month.toString().padLeft(2, '0')}-${yesterday.day.toString().padLeft(2, '0')}';
      if (_lastDailyDate == yesterdayKey) {
        _dailyStreak += 1;
      } else {
        _dailyStreak = 1;
      }
      _lastDailyDate = _todayKey;
      await _prefs?.setString(_kDailyDateKey, _lastDailyDate);
      await _prefs?.setInt(_kDailyStreakKey, _dailyStreak);
    }

    notifyListeners();
    await _prefs?.setInt(_kCoinsKey, _coins);
    await _prefs?.setInt(_kBestScoreKey, _bestScore);
    await _prefs?.setInt(_kTotalCorrectKey, _totalCorrect);
  }
}
