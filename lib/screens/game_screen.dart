import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:game/screens/cyberion_game.dart';

class BootcampGameScreen extends StatefulWidget {
  final int level;
  const BootcampGameScreen({super.key, required this.level});

  @override
  State<BootcampGameScreen> createState() => _BootcampGameScreenState();
}

class _BootcampGameScreenState extends State<BootcampGameScreen> {
  late final CyberionGame game;

  @override
  void initState() {
    super.initState();
    // Ініціалізуємо рушій і передаємо рівень
    game = CyberionGame(currentLevel: widget.level);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Шар 1: Гра Flame
          GameWidget(game: game),
          
          // Шар 2: Тільки кнопка виходу в меню
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: IconButton(
                icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 35),
                onPressed: () => Navigator.pop(context), // Повернення в меню
              ),
            ),
          ),
        ],
      ),
    );
  }
}