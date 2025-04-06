import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:myapp/common/locale/locale_provider.dart';
import 'package:myapp/common/navigation/route_manager.dart';
import 'package:myapp/common/responsive/responsive_app.dart';
import 'package:myapp/common/theme/theme_provider.dart';
import 'package:myapp/common/theme/themes.dart';
import 'package:myapp/core/services/audio_service.dart';
import 'package:myapp/features/auth/screens/sign_in_screen.dart';
import 'package:myapp/features/mainPage/MainPage.dart';
import 'package:myapp/features/splash/splash_screen.dart';
import 'package:myapp/features/utsav/providers/UtsavVoucherProvider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Set preferred orientations to portrait only by default
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Configure system UI overlay to make status bar visible and transparent
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent, // Transparent status bar
      statusBarIconBrightness:
          Brightness.dark, // Dark icons for light background
      statusBarBrightness: Brightness.light, // iOS status bar brightness
    ),
  );

  // Initialize audio service
  await AudioService().initialize();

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
            // Show MainPage if user is signed in, otherwise show SplashScreen
            home: SplashScreen(
              onComplete: () {
                print('onComplete');
                // Navigate to SignInScreen after splash if not signed in
                // Navigator.of(context).push(
                //   MaterialPageRoute(
                //       builder: (context) =>
                //           showHome ? const MainPage() : const SignInScreen()),
                // );
              },
            ),
            routes: {
              RouteManager.mainPage: (context) =>
                  showHome ? const MainPage() : const SignInScreen(),
            },
            onGenerateRoute: RouteManager.generateRoute,
          ),
        );
      },
    );
  }
}
