import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:studyxp_app/providers/app_provider.dart';
import 'package:studyxp_app/screens/login_screen.dart';
import 'package:studyxp_app/screens/character_creation_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => AppProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, appProvider, child) {
        return MaterialApp(
          title: 'StudyXp',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.deepPurple,
              brightness: Brightness.light,
            ),
            useMaterial3: true,
          ),
          darkTheme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.deepPurple,
              brightness: Brightness.dark,
            ),
            useMaterial3: true,
          ),
          themeMode: appProvider.themeMode,
          debugShowCheckedModeBanner: false,
          home: const LoginScreen(),
          // home: const CharacterCreationScreen(),
        );
      },
    );
  }
}
