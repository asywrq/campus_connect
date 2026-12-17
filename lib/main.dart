import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'screens/about_screen.dart';
import 'screens/home_screen.dart';
import 'screens/campus_guide_screen.dart';
import 'models/campus_view_settings.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => CampusViewSettings(),
      child: const CampusConnectApp(), // your existing app root name
    ),
  );
}

class CampusConnectApp extends StatelessWidget {
  const CampusConnectApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        appBarTheme: const AppBarTheme(centerTitle: true),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.dark,
        ),
      ),
      themeMode: ThemeMode.system,
      home: const HomeScreen(),
      routes: {
        '/about': (_) => const AboutScreen(),
        '/guide': (_) => const CampusGuideScreen(),
      },
    );
  }
}
