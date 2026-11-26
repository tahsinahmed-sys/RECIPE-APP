import 'package:flutter/material.dart';

import 'screens/intro_screen.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const RecipeApp());
}

class RecipeApp extends StatelessWidget {
  const RecipeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'NEO RECIPE',
      theme: AppTheme.darkTheme,
      home: const IntroScreen(),
    );
  }
}
