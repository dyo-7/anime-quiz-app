import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'app.dart';
import 'services/app_state.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Keep status bar icons crisp against the dark default background.
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: Color(0xFF0A0D18),
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );

  // =========================================================================
  // AdMob Initialization Slot:
  // When adding `google_mobile_ads`, uncomment the line below:
  //   await MobileAds.instance.initialize();
  // =========================================================================

  final appState = AppState();
  await appState.init();

  runApp(OtakuQuestApp(appState: appState));
}
