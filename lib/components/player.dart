import 'package:flame/components.dart';
import 'package:flutter/services.dart';
import 'collision_block.dart';
import 'custom_hitbox.dart';
import 'utils.dart';

class Player extends SpriteComponent with KeyboardHandler {
  Vector2 velocity = Vector2.zero();
  Vector2 keyboardVelocity = Vector2.zero(); // Окрема швидкість для клавіатури
  final double moveSpeed = 120.0;
  
  final JoystickComponent? joystick;
  List<CollisionBlock> collisionBlocks = [];
  
  bool isAttacking = false;
  
  // 1. ДОДАЄМО ПРАПОРЕЦЬ НАПРЯМКУ
  bool isFacingRight = true; 
  
  CustomHitbox hitbox = CustomHitbox(
    offsetX: 8, 
    offsetY: 16, 
    width: 16, 
    height: 16
  );

  Player({this.joystick}) : super(size: Vector2(32, 32)); 

  @override
  Future<void> onLoad() async {
    sprite = await Sprite.load('keanu.png');
  }

  @override
  void update(double dt) {
    if (!isAttacking) {
      _updatePlayerMovement();
      
      position.x += velocity.x * dt;
      _checkHorizontalCollisions();
      
      position.y += velocity.y * dt;
      _checkVerticalCollisions();
    }

    super.update(dt);
  }

  void _updatePlayerMovement() {
    // ==========================================
    // 2. ВИПРАВЛЕНО ПРОБЛЕМУ "КОВЗАННЯ"
    // ==========================================
    if (joystick != null && !joystick!.delta.isZero()) {
      // Якщо тягнемо джойстик — беремо напрямок з нього
      velocity = joystick!.relativeDelta * moveSpeed;
    } else {
      // Якщо джойстик ВІДПУЩЕНО — беремо значення клавіатури 
      // (яке дорівнює 0, якщо нічого не натиснуто, тому він миттєво зупиниться)
      velocity = keyboardVelocity;
    }

    // ==========================================
    // 3. ЛОГІКА ПОВОРОТУ ГЕРОЯ (ВЛІВО/ВПРАВО)
    // ==========================================
    // Якщо йдемо вправо, але картинка дивиться вліво -> розвернути
    if (velocity.x > 0 && !isFacingRight) {
      flipHorizontallyAroundCenter();
      isFacingRight = true;
    } 
    // Якщо йдемо вліво, але картинка дивиться вправо -> розвернути
    else if (velocity.x < 0 && isFacingRight) {
      flipHorizontallyAroundCenter();
      isFacingRight = false;
    }
  }

  void _checkHorizontalCollisions() {
    for (final block in collisionBlocks) {
      if (checkCollision(this, block)) {
        if (velocity.x > 0) { 
          velocity.x = 0;
          position.x = block.x - hitbox.offsetX - hitbox.width;
        }
        if (velocity.x < 0) { 
          velocity.x = 0;
          position.x = block.x + block.width + hitbox.width + hitbox.offsetX;
        }
      }
    }
  }

  void _checkVerticalCollisions() {
    for (final block in collisionBlocks) {
      if (checkCollision(this, block)) {
        if (velocity.y > 0) { 
          velocity.y = 0;
          position.y = block.y - hitbox.offsetY - hitbox.height;
        }
        if (velocity.y < 0) { 
          velocity.y = 0;
          position.y = block.y + block.height - hitbox.offsetY;
        }
      }
    }
  }

  void attack() {
    if (isAttacking) return;
    isAttacking = true;
    velocity = Vector2.zero(); // Зупиняємо героя для замаху
    print("ВЖУХ! Удар мечем!");
    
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
    
    if (keysPressed.contains(LogicalKeyboardKey.space)) attack();

    // Записуємо швидкість від клавіатури. 
    // Використовуємо .normalized(), щоб рух по діагоналі не був швидшим!
    final direction = Vector2(dirX, dirY);
    if (!direction.isZero()) {
      keyboardVelocity = direction.normalized() * moveSpeed;
    } else {
      keyboardVelocity = Vector2.zero(); // Зупинка, коли клавіші відпущено
    }
    
    return true;
  }
}