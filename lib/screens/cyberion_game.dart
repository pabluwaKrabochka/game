import 'package:flame/game.dart';
import 'package:flame/input.dart';
import 'package:flame_tiled/flame_tiled.dart';
import 'package:flutter/material.dart';
import 'package:game/components/ground_block.dart';
import 'package:game/components/player.dart';


class CyberionGame extends FlameGame with HasKeyboardHandlerComponents, HasCollisionDetection {
  final int currentLevel;

  CyberionGame({required this.currentLevel});

  @override
  Future<void> onLoad() async {
    // 1. НАЛАШТУВАННЯ КАМЕРИ
    // Оскільки тайли 16x16 дуже дрібні, ми наближаємо камеру у 2.5 рази.
    // Можеш погратися з цим значенням (наприклад 3.0 або 2.0), щоб підібрати ідеальний масштаб.
    camera.viewfinder.zoom = 2.5;

    // 2. ЗАВАНТАЖЕННЯ КАРТИ TILED
    try {
      // Завантажуємо твій файл lbl1.tmx (розмір тайла 16x16)
      final levelMap = await TiledComponent.load('lbl1.tmx', Vector2.all(16));
      add(levelMap);

      // Завантаження колізій (твердої землі). 
      // Оскільки в тебе зараз тільки шар Background, система просто проігнорує цей блок, 
      // і гра не вилетить з помилкою. Коли додаш шар 'Collisions' у Tiled, він запрацює автоматично.
     // 1. Отримуємо шар об'єктів з Tiled
final collisionLayer = levelMap.tileMap.getLayer<ObjectGroup>('Collisions');

// 2. Якщо такий шар існує...
if (collisionLayer != null) {
  // 3. Беремо кожен прямокутник (об'єкт) з цього шару
  for (final collision in collisionLayer.objects) {
    // 4. Створюємо для нього фізичну "коробку" у грі
    add(
      GroundBlock(
        position: Vector2(collision.x, collision.y),
        size: Vector2(collision.width, collision.height),
      )
    );
  }
}
    } catch (e) {
      debugPrint('Помилка завантаження карти Tiled: $e');
    }

    // 3. ДОДАЄМО ГРАВЦЯ
    final mainCharacter = Player();
    // Спавнимо героя (координати X та Y). 
    mainCharacter.position = Vector2(50, 50); 
    add(mainCharacter);

    // 4. ФОКУС КАМЕРИ НА ГРАВЦІ
    // Це магічний рядок, який змушує камеру завжди тримати героя в центрі екрана
    camera.follow(mainCharacter);
  }
}