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
  // Зберігаємо параметр рівня для сумісності з меню
  final int currentLevel;

  CyberionGame({required this.currentLevel});

  @override
  Future<void> onLoad() async {
    // ==========================================
    // 1. АДАПТИВНА І СФОКУСОВАНА КАМЕРА
    // ==========================================
    // 160.0 пікселів — це 10 тайлів по висоті екрана.
    // Ширина автоматично розтягнеться пропорційно екрану телефона.
    final double visibleHeight = 160.0; 
    
    camera.viewfinder.visibleGameSize = Vector2(
      size.x * (visibleHeight / size.y), 
      visibleHeight                      
    );
    
    camera.viewfinder.anchor = Anchor.center;

    Vector2 playerSpawnPosition = Vector2(50, 50);
    List<CollisionBlock> collisionBlocks = []; 

    // ==========================================
    // 2. ЗАВАНТАЖЕННЯ КАРТИ ТА ОБ'ЄКТІВ
    // ==========================================
    try {
      // Якщо маєш кілька рівнів, можеш замінити 'lvl1.tmx' на 'lvl$currentLevel.tmx'
      final levelMap = await TiledComponent.load('lvl1.tmx', Vector2.all(16));
      add(levelMap);

      // Збираємо колізії (непрохідні стіни)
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

      // Збираємо точку спавну гравця
      final spawnLayer = levelMap.tileMap.getLayer<ObjectGroup>('Spawnpoints');
      if (spawnLayer != null) {
        for (final object in spawnLayer.objects) {
          if (object.name == 'Player' || object.type == 'Player') {
            playerSpawnPosition = Vector2(object.x, object.y);
          }
        }
      }

      // Вираховуємо повний розмір намальованої карти
      final mapWidth = levelMap.tileMap.map.width * 16.0;
      final mapHeight = levelMap.tileMap.map.height * 16.0;

      // Блокуємо камеру, щоб вона не виходила за межі стін Tiled
      camera.setBounds(Rectangle.fromLTWH(0, 0, mapWidth, mapHeight));

    } catch (e) {
      debugPrint('Помилка завантаження карти: $e');
    }

    // ==========================================
    // 3. ІНТЕРФЕЙС (ДЖОЙСТИК ТА КНОПКИ)
    // ==========================================
    final knobPaint = BasicPalette.white.withAlpha(200).paint();
    final backgroundPaint = BasicPalette.white.withAlpha(100).paint();
    
    // Джойстик для руху
    final joystick = JoystickComponent(
      knob: CircleComponent(radius: 20, paint: knobPaint),
      background: CircleComponent(radius: 50, paint: backgroundPaint),
      margin: const EdgeInsets.only(left: 40, bottom: 40),
    );
    camera.viewport.add(joystick);

    // Кнопка атаки
    final attackButton = HudButtonComponent(
      button: CircleComponent(radius: 30, paint: knobPaint),
      buttonDown: CircleComponent(radius: 30, paint: BasicPalette.red.withAlpha(200).paint()),
      margin: const EdgeInsets.only(right: 40, bottom: 40),
      onPressed: () {}, // Перевизначимо після створення гравця
    );
    camera.viewport.add(attackButton);

    // ==========================================
    // 4. ГРАВЕЦЬ ТА ПРИВ'ЯЗКА ДІЙ
    // ==========================================
    final mainCharacter = Player(joystick: joystick);
    mainCharacter.position = playerSpawnPosition;
    
    // Передаємо масив стін гравцю для математики ковзання
    mainCharacter.collisionBlocks = collisionBlocks; 
    
    // Прив'язуємо кнопку до удару мечем
    attackButton.onPressed = mainCharacter.attack;

    add(mainCharacter);
    
    // Камера завжди літає за героєм
    camera.follow(mainCharacter);
  }
}