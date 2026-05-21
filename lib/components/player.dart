import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class Player extends SpriteComponent with KeyboardHandler {
  Vector2 velocity = Vector2.zero();
  final double speed = 300.0;

  Player() : super(size: Vector2(100, 100), anchor: Anchor.center);

  @override
  Future<void> onLoad() async {
    sprite = await Sprite.load('keanu.png');

    final textPaint = TextPaint(
      style: GoogleFonts.bebasNeue(
        fontSize: 32,
        color: Colors.white,
        letterSpacing: 2.0,
        shadows: const [
          Shadow(color: Colors.redAccent, blurRadius: 6, offset: Offset(2, 2)),
          Shadow(color: Colors.black, blurRadius: 4, offset: Offset(-1, -1)),
        ],
      ),
    );

    final nickname = TextComponent(
      text: 'бепсік',
      textRenderer: textPaint,
      anchor: Anchor.bottomCenter,
      position: Vector2(size.x / 2, -10), 
    );

    add(nickname);
  }

  @override
  void update(double dt) {
    position += velocity * dt;
    super.update(dt);
  }

  @override
  bool onKeyEvent(KeyEvent event, Set<LogicalKeyboardKey> keysPressed) {
    int dirX = 0;
    int dirY = 0;

    if (keysPressed.contains(LogicalKeyboardKey.keyA) || keysPressed.contains(LogicalKeyboardKey.arrowLeft)) dirX -= 1;
    if (keysPressed.contains(LogicalKeyboardKey.keyD) || keysPressed.contains(LogicalKeyboardKey.arrowRight)) dirX += 1;
    if (keysPressed.contains(LogicalKeyboardKey.keyW) || keysPressed.contains(LogicalKeyboardKey.arrowUp)) dirY -= 1;
    if (keysPressed.contains(LogicalKeyboardKey.keyS) || keysPressed.contains(LogicalKeyboardKey.arrowDown)) dirY += 1;

    velocity = Vector2(dirX.toDouble(), dirY.toDouble()) * speed;
    return true;
  }
}