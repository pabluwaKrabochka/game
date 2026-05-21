import 'package:flutter/material.dart';
import 'screens/main_menu_screen.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    // Вказуємо чорний фон для всього додатка глобально!
    theme: ThemeData(
      scaffoldBackgroundColor: Colors.black, 
      canvasColor: Colors.black,
    ),
    home: const MainMenuScreen(),
  ));
}