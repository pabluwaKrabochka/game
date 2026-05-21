import 'player.dart';
import 'collision_block.dart';

bool checkCollision(Player player, CollisionBlock block) {
  final hitbox = player.hitbox;
  final playerX = player.position.x + hitbox.offsetX;
  final playerY = player.position.y + hitbox.offsetY;
  final playerWidth = hitbox.width;
  final playerHeight = hitbox.height;

  final blockX = block.x;
  final blockY = block.y;
  final blockWidth = block.width;
  final blockHeight = block.height;

  // Враховуємо розворот спрайту вліво (якщо scale.x від'ємний)
  final fixedX = player.scale.x < 0 
      ? player.position.x - (hitbox.offsetX * 2) - playerWidth 
      : playerX;

  return (
    playerY < blockY + blockHeight &&
    playerY + playerHeight > blockY &&
    fixedX < blockX + blockWidth &&
    fixedX + playerWidth > blockX
  );
}