import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/generated/app_localizations.dart'; // ✅ hasil flutter gen-l10n

import 'login_page.dart';
import 'register_page.dart';
import 'home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDarkMode = false;
  Locale _locale = const Locale('id'); // 🇮🇩 default Indonesia

  void _toggleTheme() {
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
  }

  void _changeLanguage(String langCode) {
    setState(() {
      _locale = Locale(langCode);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Luarsekolah Clone',
      debugShowCheckedModeBanner: false,

      // 🌍 Localization setup
      locale: _locale,
      supportedLocales: const [
        Locale('en'),
        Locale('id'),
      ],
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      // 🎨 Tema default
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: const Color(0xFF00A86B),
        colorScheme: const ColorScheme.light(
          primary: Color(0xFF00A86B),
          secondary: Color(0xFF4CAF50),
        ),
        useMaterial3: false,
      ),

      // 🌙 Dark theme
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xFF00A86B),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF00A86B),
          secondary: Color(0xFF4CAF50),
        ),
        useMaterial3: false,
      ),
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,

      // 🧭 Routing
      initialRoute: '/login',
      routes: {
        '/login': (context) => const LoginPage(),
        '/register': (context) => const RegisterPage(),
        '/home': (context) => HomePage(
              onToggleTheme: _toggleTheme,
              isDarkMode: _isDarkMode,
              onLanguageChange: _changeLanguage,
            ),
      },
    );
  }
}