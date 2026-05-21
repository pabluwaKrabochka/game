import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'game_screen.dart';

class LevelSelectionScreen extends StatelessWidget {
  const LevelSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage('assets/images/nis.jpg'),
            fit: BoxFit.cover,
            // Світліше затемнення (0.4), щоб фон було гарно видно, як у Головному меню
            colorFilter: ColorFilter.mode(Colors.black.withOpacity(0.4), BlendMode.darken),
          ),
        ),
        // SafeArea захищає від наїздів на системні іконки телефону (батарея, час)
        child: SafeArea(
          child: Column(
            children: [
              // ----------------------------------------------------
              // КАСТОМНИЙ ЗАГОЛОВОК (Замість AppBar)
              // ----------------------------------------------------
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 15.0),
                child: Row(
                  children: [
                    // Кнопка назад
                    IconButton(
                      icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white, size: 28),
                      onPressed: () => Navigator.pop(context),
                    ),
                    
                    // Адаптивний текст
                    Expanded(
                      child: Padding(
                        // Додаємо відступ справа, щоб збалансувати кнопку і відцентрувати текст
                        padding: const EdgeInsets.only(right: 48.0), 
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            'ОБЕРІТЬ МАРШРУТ',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.bebasNeue(
                              fontSize: 40, 
                              color: Colors.white, 
                              letterSpacing: 2.0,
                              shadows: const [Shadow(color: Colors.black, blurRadius: 5)],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              
              // ----------------------------------------------------
              // СПИСОК РІВНІВ (ListView для скролінгу)
              // ----------------------------------------------------
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: ListView(
                    physics: const BouncingScrollPhysics(), // Плавний "гумовий" скрол
                    children: [
                      const SizedBox(height: 10),
                      _buildLevelCard(
                        context,
                        level: 1,
                        title: 'РІВЕНЬ 1',
                        description: 'Прорвися через натовп руінерів.',
                        isLocked: false,
                      ),
                      const SizedBox(height: 20),
                      _buildLevelCard(
                        context,
                        level: 2,
                        title: 'РІВЕНЬ 2',
                        description: 'Пройди фейс-контроль.',
                        isLocked: true,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ----------------------------------------------------
  // АДАПТИВНА КАРТКА РІВНЯ
  // ----------------------------------------------------
  Widget _buildLevelCard(BuildContext context, {required int level, required String title, required String description, required bool isLocked}) {
    final borderColor = isLocked ? Colors.redAccent.withOpacity(0.5) : Colors.greenAccent;
    final glowColor = isLocked ? Colors.transparent : Colors.greenAccent.withOpacity(0.4);

    return GestureDetector(
      onTap: isLocked
          ? null
          : () {
            Navigator.pushReplacement(
  context,
  PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) => BootcampGameScreen(level: level),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(
        opacity: animation,
        child: child,
      );
    },
    transitionDuration: const Duration(milliseconds: 500),
  ),
);
            },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.75), // Зробили картку трохи темнішою для контрасту
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: borderColor, width: 2),
          boxShadow: [
            BoxShadow(color: glowColor, blurRadius: 15, spreadRadius: 1),
          ],
        ),
        child: Row(
          children: [
            // Іконка
            Icon(
              isLocked ? Icons.lock_outline : Icons.play_arrow,
              color: isLocked ? Colors.redAccent : Colors.greenAccent,
              size: 45,
            ),
            const SizedBox(width: 20),
            
            // Текстовий блок
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Назва рівня теж адаптивна
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      title,
                      style: GoogleFonts.bebasNeue(
                        fontSize: 32,
                        color: isLocked ? Colors.grey : Colors.white,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  
                  // Опис з обмеженням рядків (щоб не ламало висоту картки на вузьких екранах)
                  Text(
                    description,
                    style: TextStyle(
                      color: isLocked ? Colors.grey.shade600 : Colors.white70, 
                      fontSize: 15,
                    ),
                    maxLines: 2, 
                    overflow: TextOverflow.ellipsis, // Додає "..." якщо опис задовгий
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}