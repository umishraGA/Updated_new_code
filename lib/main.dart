import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:myapp/common/locale/locale_provider.dart';
import 'package:myapp/common/navigation/route_manager.dart';
import 'package:myapp/common/responsive/responsive_app.dart';
import 'package:myapp/common/theme/theme_provider.dart';
import 'package:myapp/common/theme/themes.dart';
import 'package:myapp/features/mainPage/MainPage.dart';
import 'package:myapp/features/splash/splash_screen.dart';
import 'package:myapp/features/utsav/providers/UtsavVoucherProvider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final showHome = prefs.getBool('showHome') ?? false;

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => LocaleProvider()),
        ChangeNotifierProvider(create: (_) {
          final provider = UtsavVoucherProvider();
          // Initialize with sample data for testing
          provider.initSampleData();
          return provider;
        }),
      ],
      child: MyApp(showHome: showHome),
    ),
  );
}

class MyApp extends StatelessWidget {
  final bool showHome;

  const MyApp({
    super.key,
    required this.showHome,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer2<ThemeProvider, LocaleProvider>(
      builder: (context, themeProvider, localeProvider, child) {
        return ResponsiveApp(
          materialApp: MaterialApp(
            title: 'Happening Bazar',
            theme: AppThemes.lightThemes[themeProvider.colorTheme],
            themeMode: ThemeMode.light,
            locale: localeProvider.locale,
            debugShowCheckedModeBanner: false,
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: const [
              Locale('en', ''), // English
            ],
            // Start with splash screen
            home: SplashScreen(onComplete: () {
              // This is just a placeholder - navigation happens in SplashScreen
            }),
            routes: {
              RouteManager.mainPage: (context) => const MainPage(),
            },
            onGenerateRoute: RouteManager.generateRoute,
          ),
        );
      },
    );
  }
}
