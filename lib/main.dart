import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/app_state.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // التهيئة الآمنة للـ SharedPreferences
  final prefs = await SharedPreferences.getInstance();

  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => AppState(prefs))],
      child: const ParisStoreApp(),
    ),
  );
}

class ParisStoreApp extends StatelessWidget {
  const ParisStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(
      builder: (context, appState, child) {
        return MaterialApp(
          title: 'متجر باريس | Paris Store',
          debugShowCheckedModeBanner: false,

          // إدارة الثيمات بسلاسة
          // themeMode: appState.isDarkMode ? ThemeMode.dark : ThemeMode.light,
          // theme: AppTheme.lightTheme,
          // darkTheme: AppTheme.darkTheme,
          // دعم اللغات (العربية والإنجليزية لمرونة المتجر)
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [Locale('ar', 'AE'), Locale('en', 'US')],
          locale: const Locale('ar', 'AE'),

          // الصفحة الرئيسية
          home: const SplashScreen(),
        );
      },
    );
  }
}
