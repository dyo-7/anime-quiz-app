import 'package:material_ui/material_ui.dart';
import 'screens/home_screen.dart';
import 'services/app_state.dart';
import 'theme/app_theme.dart';

class OtakuQuestApp extends StatelessWidget {
  final AppState appState;

  const OtakuQuestApp({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        return MaterialApp(
          title: appState.isArabic ? 'أوتاكو كويست' : 'OtakuQuest',
          debugShowCheckedModeBanner: false,
          locale: appState.locale,
          supportedLocales: const [
            Locale('ar'),
            Locale('en'),
          ],
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
          theme: AppTheme.lightTheme(),
          darkTheme: AppTheme.darkTheme(),
          themeMode: appState.isDarkMode ? ThemeMode.dark : ThemeMode.light,
          home: HomeScreen(appState: appState),
        );
      },
    );
  }
}
