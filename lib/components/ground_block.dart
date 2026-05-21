import 'package:flame/collisions.dart';
import 'package:flame/components.dart';

class GroundBlock extends PositionComponent {
  GroundBlock({required super.position, required super.size});

  @override
  Future<void> onLoad() async {
    // Додаємо фізичне тіло (Hitbox)
    add(RectangleHitbox()..collisionType = CollisionType.passive);
  }
}