import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Обов'язково для керування екраном
import 'screens/main_menu_screen.dart';

void main() async {
  // Цей рядок обов'язковий перед ініціалізацією системних служб
  WidgetsFlutterBinding.ensureInitialized();

  // Фіксуємо горизонтальну орієнтацію екрана (Landscape)
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);

  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      scaffoldBackgroundColor: Colors.black, 
      canvasColor: Colors.black,
    ),
    home: const MainMenuScreen(),
  ));
}