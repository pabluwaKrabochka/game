import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flame/input.dart';
import 'package:flame/palette.dart';
import 'package:flame/experimental.dart';
import 'package:flame_tiled/flame_tiled.dart';
import 'package:flutter/material.dart';
import '../components/collision_block.dart';
import '../components/player.dart';

class CyberionGame extends FlameGame with HasKeyboardHandlerComponents {
  final int currentLevel; 
  CyberionGame({required this.currentLevel});

  @override
  Future<void> onLoad() async {
    camera.viewfinder.zoom = 2.0; // Для підземелля зум 2 або 3 — ідеально
    Vector2 playerSpawnPosition = Vector2(50, 50);
    List<CollisionBlock> collisionBlocks = []; 

    try {
      // ЗАВАНТАЖУЄМО ТВІЙ НОВИЙ РІВЕНЬ
       final mapName = 'lvl$currentLevel.tmx';
      final levelMap = await TiledComponent.load(mapName, Vector2.all(16));
      add(levelMap);

      // 1. ЗБИРАЄМО КОЛІЗІЇ
      final collisionLayer = levelMap.tileMap.getLayer<ObjectGroup>('Collisions');
      if (collisionLayer != null) {
        for (final collision in collisionLayer.objects) {
          final block = CollisionBlock(
            position: Vector2(collision.x, collision.y),
            size: Vector2(collision.width, collision.height),
          );
          collisionBlocks.add(block);
          add(block); 
        }
      }

      // 2. ЗБИРАЄМО ТОЧКУ СПАВНУ
      final spawnLayer = levelMap.tileMap.getLayer<ObjectGroup>('Spawnpoints');
      if (spawnLayer != null) {
        for (final object in spawnLayer.objects) {
          if (object.name == 'Player' || object.type == 'Player') {
            playerSpawnPosition = Vector2(object.x, object.y);
          }
        }
      }

      // Обмеження камери по розміру твого підземелля
      final mapWidth = levelMap.tileMap.map.width * 16.0;
      final mapHeight = levelMap.tileMap.map.height * 16.0;
      camera.setBounds(Rectangle.fromLTWH(0, 0, mapWidth, mapHeight));

    } catch (e) {
      debugPrint('Помилка завантаження карти: $e');
    }

    // 3. ЕКРАННИЙ ДЖОЙСТИК (РУХ)
    final knobPaint = BasicPalette.white.withAlpha(200).paint();
    final backgroundPaint = BasicPalette.white.withAlpha(100).paint();
    final joystick = JoystickComponent(
      knob: CircleComponent(radius: 20, paint: knobPaint),
      background: CircleComponent(radius: 50, paint: backgroundPaint),
      margin: const EdgeInsets.only(left: 40, bottom: 40),
    );
    camera.viewport.add(joystick);

    // 4. ЕКРАННА КНОПКА АТАКИ МЕЧЕМ (Для сенсорного екрану)
    final attackButton = HudButtonComponent(
      button: CircleComponent(radius: 30, paint: knobPaint),
      buttonDown: CircleComponent(radius: 30, paint: BasicPalette.red.withAlpha(200).paint()),
      margin: const EdgeInsets.only(right: 40, bottom: 40),
      onPressed: () {
        // Логіка удару (викличеться метод attack у Player)
        // Ми це зробимо через подію або передачу посилання на гравця нижче
      },
    );
    camera.viewport.add(attackButton);

    // 5. ГРАВЕЦЬ
    final mainCharacter = Player(joystick: joystick);
    mainCharacter.position = playerSpawnPosition;
    mainCharacter.collisionBlocks = collisionBlocks; // Передаємо стіни гравцю
    
    // Прив'язуємо кнопку до атаки героя
    attackButton.onPressed = mainCharacter.attack;

    add(mainCharacter);
    camera.follow(mainCharacter);
    debugPrint("Завантажуємо рівень: $currentLevel");
  }
}