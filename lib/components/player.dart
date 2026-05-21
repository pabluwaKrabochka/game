import 'package:flame/components.dart';
import 'package:flutter/services.dart';
import 'collision_block.dart';
import 'custom_hitbox.dart';
import 'utils.dart';

class Player extends SpriteComponent with KeyboardHandler {
  Vector2 velocity = Vector2.zero();
  final double moveSpeed = 120.0; // Швидкість для підземелля
  
  final JoystickComponent? joystick;
  List<CollisionBlock> collisionBlocks = [];
  
  bool isAttacking = false; // Стан атаки мечем
  
  // Хітбокс. Припустимо, герой 32х32 пікселі. 
  // Ми робимо хітбокс меншим, щоб він був тільки "в ногах".
  CustomHitbox hitbox = CustomHitbox(
    offsetX: 8, 
    offsetY: 16, // Зміщуємо колізію вниз (до ніг)
    width: 16, 
    height: 16
  );

  Player({this.joystick}) : super(size: Vector2(32, 32)); // Розмір спрайту в Tiny Dungeon зазвичай 16х16 або 32x32

  @override
  Future<void> onLoad() async {
    sprite = await Sprite.load('keanu.png'); // Заміниш на свого лицаря
  }

  @override
  void update(double dt) {
    if (!isAttacking) {
      _updatePlayerMovement();
      
      // 1. Рухаємось по X і перевіряємо стіни
      position.x += velocity.x * dt;
      _checkHorizontalCollisions();
      
      // 2. Рухаємось по Y і перевіряємо стіни
      position.y += velocity.y * dt;
      _checkVerticalCollisions();
    }

    super.update(dt);
  }

  void _updatePlayerMovement() {
    if (joystick != null && !joystick!.delta.isZero()) {
      velocity = joystick!.relativeDelta * moveSpeed;
    }

    // Розворот персонажа вліво/вправо
    if (velocity.x > 0 && scale.x < 0) {
      flipHorizontallyAroundCenter();
    } else if (velocity.x < 0 && scale.x > 0) {
      flipHorizontallyAroundCenter();
    }
  }

  void _checkHorizontalCollisions() {
    for (final block in collisionBlocks) {
      if (checkCollision(this, block)) {
        if (velocity.x > 0) { // Йшли вправо і вдарились
          velocity.x = 0;
          position.x = block.x - hitbox.offsetX - hitbox.width;
        }
        if (velocity.x < 0) { // Йшли вліво і вдарились
          velocity.x = 0;
          position.x = block.x + block.width + hitbox.width + hitbox.offsetX;
        }
      }
    }
  }

  void _checkVerticalCollisions() {
    for (final block in collisionBlocks) {
      if (checkCollision(this, block)) {
        if (velocity.y > 0) { // Йшли вниз і вдарились
          velocity.y = 0;
          position.y = block.y - hitbox.offsetY - hitbox.height;
        }
        if (velocity.y < 0) { // Йшли вгору і вдарились
          velocity.y = 0;
          position.y = block.y + block.height - hitbox.offsetY;
        }
      }
    }
  }

  // Заготовка для удару мечем
  void attack() {
    if (isAttacking) return;
    isAttacking = true;
    velocity = Vector2.zero(); // Зупиняємось під час удару
    print("ВЖУХ! Удар мечем!");
    // TODO: Додати логіку нанесення шкоди ворогам
    
    // Через 0.3 секунди закінчуємо атаку
    Future.delayed(const Duration(milliseconds: 300), () {
      isAttacking = false;
    });
  }

  @override
  bool onKeyEvent(KeyEvent event, Set<LogicalKeyboardKey> keysPressed) {
    double dirX = 0.0;
    double dirY = 0.0;

    if (keysPressed.contains(LogicalKeyboardKey.keyA)) dirX -= 1;
    if (keysPressed.contains(LogicalKeyboardKey.keyD)) dirX += 1;
    if (keysPressed.contains(LogicalKeyboardKey.keyW)) dirY -= 1;
    if (keysPressed.contains(LogicalKeyboardKey.keyS)) dirY += 1;
    
    // Пробіл для атаки мечем
    if (keysPressed.contains(LogicalKeyboardKey.space)) attack();

    if (joystick == null || joystick!.delta.isZero()) {
      velocity = Vector2(dirX, dirY) * moveSpeed;
    }
    return true;
  }
}