import 'dart:async';
import 'package:material_ui/material_ui.dart';
import '../l10n/app_strings.dart';
import '../theme/app_theme.dart';

/// ============================================================================
/// Google AdMob Integration Service (Dedicated Ad Slot)
/// ============================================================================
///
/// To enable REAL Google AdMob Rewarded Ads:
/// 1. Add the package in `pubspec.yaml`:
///      dependencies:
///        google_mobile_ads: ^5.3.0
///
/// 2. Add your AdMob App ID in:
///    - Android (`android/app/src/main/AndroidManifest.xml` inside `<application>`):
///      ```xml
///      <meta-data
///          android:name="com.google.android.gms.ads.APPLICATION_ID"
///          android:value="ca-app-pub-3940256099942544~3347511713"/>
///      ```
///    - iOS (`ios/Runner/Info.plist`):
///      ```xml
///      <key>GADApplicationIdentifier</key>
///      <string>ca-app-pub-3940256099942544~1458002511</string>
///      ```
///
/// 3. Initialize the SDK in `main()`:
///      WidgetsFlutterBinding.ensureInitialized();
///      await MobileAds.instance.initialize();
///
/// 4. Replace the simulated dialog in `showRewardedAd()` below with:
///      RewardedAd.load(
///        adUnitId: AdService.rewardedAdUnitId,
///        request: const AdRequest(),
///        rewardedAdLoadCallback: RewardedAdLoadCallback(
///          onAdLoaded: (ad) {
///            ad.show(onUserEarnedReward: (adWithoutView, reward) {
///              onRewardEarned();
///            });
///          },
///          onAdFailedToLoad: (error) => debugPrint('AdMob failed: $error'),
///        ),
///      );
/// ============================================================================
class AdService {
  AdService._();

  /// Official Google AdMob TEST Rewarded Ad Unit IDs (safe for development).
  /// Replace with your production Ad Unit IDs before publishing.
  static const String androidRewardedUnitId =
      'ca-app-pub-3940256099942544/5224354917';
  static const String iosRewardedUnitId =
      'ca-app-pub-3940256099942544/1712485313';

  /// Placeholder banner unit ID if you want to place a banner ad on home/result screens.
  static const String androidBannerUnitId =
      'ca-app-pub-3940256099942544/6300978111';
  static const String iosBannerUnitId =
      'ca-app-pub-3940256099942544/2934735716';

  /// Shows a simulated Rewarded Ad modal so lifelines work out of the box on
  /// Android, iOS, and Web until you plug in your real AdMob SDK unit IDs.
  /// Returns `true` if the user completed the ad and earned the reward.
  static Future<bool> showRewardedAd(
    BuildContext context, {
    required String rewardLabel,
    String? customClaimText,
  }) async {
    final earned = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => _MockRewardedAdDialog(
        rewardLabel: rewardLabel,
        customClaimText: customClaimText,
      ),
    );
    return earned ?? false;
  }
}

class _MockRewardedAdDialog extends StatefulWidget {
  final String rewardLabel;
  final String? customClaimText;

  const _MockRewardedAdDialog({
    required this.rewardLabel,
    this.customClaimText,
  });

  @override
  State<_MockRewardedAdDialog> createState() => _MockRewardedAdDialogState();
}

class _MockRewardedAdDialogState extends State<_MockRewardedAdDialog> {
  static const int _adDurationSeconds = 3;
  int _remaining = _adDurationSeconds;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_remaining <= 1) {
        timer.cancel();
        setState(() => _remaining = 0);
      } else {
        setState(() => _remaining -= 1);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = AppStrings.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final progress = (_adDurationSeconds - _remaining) / _adDurationSeconds;

    return Dialog(
      backgroundColor: isDark ? AppColors.darkSurface : AppColors.lightSurface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(26),
        side: BorderSide(
          color: AppColors.primaryViolet.withValues(alpha: 0.5),
          width: 1.5,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header row with AD badge and close button
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    gradient: AppColors.goldGradient,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.play_circle_filled_rounded,
                        size: 14,
                        color: Color(0xFF1A1400),
                      ),
                      SizedBox(width: 4),
                      Text(
                        'AdMob',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF1A1400),
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  icon: const Icon(Icons.close_rounded, size: 20),
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Simulated video container
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  colors: [
                    AppColors.primaryViolet.withValues(alpha: 0.28),
                    AppColors.neonCyan.withValues(alpha: 0.14),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                border: Border.all(
                  color: AppColors.neonCyan.withValues(alpha: 0.35),
                ),
              ),
              child: Column(
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 68,
                        height: 68,
                        child: CircularProgressIndicator(
                          value: _remaining == 0 ? 1 : progress,
                          strokeWidth: 5,
                          backgroundColor: Colors.white.withValues(alpha: 0.15),
                          valueColor: AlwaysStoppedAnimation<Color>(
                            _remaining == 0
                                ? AppColors.emeraldCorrect
                                : AppColors.neonCyan,
                          ),
                        ),
                      ),
                      if (_remaining == 0)
                        const Icon(
                          Icons.check_rounded,
                          size: 34,
                          color: AppColors.emeraldCorrect,
                        )
                      else
                        Text(
                          '$_remaining',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(
                    s.adDialogTitle,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    widget.rewardLabel,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: AppColors.amberGold,
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Text(
              s.adPlaceholderNote,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: 11.5,
              ),
            ),
            const SizedBox(height: 18),

            // Action button
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton.icon(
                onPressed: _remaining == 0
                    ? () => Navigator.of(context).pop(true)
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.emeraldCorrect,
                  disabledBackgroundColor:
                      AppColors.darkSurfaceElevated.withValues(alpha: 0.8),
                  foregroundColor: const Color(0xFF042111),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                icon: Icon(
                  _remaining == 0
                      ? Icons.card_giftcard_rounded
                      : Icons.hourglass_top_rounded,
                  size: 19,
                ),
                label: Text(
                  _remaining == 0
                      ? (widget.customClaimText ?? s.claimReward)
                      : s.adPlaying,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
