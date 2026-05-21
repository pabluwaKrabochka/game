import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'level_selection_screen.dart';

class MainMenuScreen extends StatelessWidget {
  const MainMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Отримуємо розміри екрану для гнучкого налаштування
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: const AssetImage('assets/images/nis.jpg'),
            fit: BoxFit.cover,
            // Зробили фон набагато світлішим (0.4 замість 0.87), щоб було видно картинку
            colorFilter: ColorFilter.mode(Colors.black.withOpacity(0.4), BlendMode.darken),
          ),
        ),
        // SafeArea гарантує, що текст не залізе під "чубчик" камери чи нижні кнопки
        child: SafeArea(
          child: Center(
            child: Padding(
              // Додаємо відступи по боках, щоб текст не прилипав до країв екрану
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Spacer(flex: 3), // Відштовхує контент трохи вниз
                  
                  // FittedBox автоматично масштабує текст під будь-яку ширину екрану!
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      'КІБЕРІОН',
                      textAlign: TextAlign.center, // Вирівнювання по центру
                      style: GoogleFonts.bebasNeue(
                        // Ставимо великий шрифт, але FittedBox його зменшить, якщо екран вузький
                        fontSize: 130, 
                        color: Colors.redAccent,
                        letterSpacing: 10.0,
                        shadows: [
                          Shadow(color: Colors.redAccent.withOpacity(0.8), blurRadius: 20),
                          const Shadow(color: Colors.black, blurRadius: 10, offset: Offset(4, 4)),
                        ],
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 10),
                  
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      'БУТКЕМП ХАРДЛАЙНЕРА',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.bebasNeue(
                        fontSize: 35,
                        color: Colors.yellowAccent,
                        letterSpacing: 4.0,
                        shadows: const [
                          Shadow(color: Colors.black, blurRadius: 8, offset: Offset(2, 2))
                        ],
                      ),
                    ),
                  ),
                  
                  const Spacer(flex: 2),

                  // Адаптивна кнопка
                  GestureDetector(
                    onTap: () {
                    Navigator.push(
  context,
  PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) => const LevelSelectionScreen(),
    // Налаштовуємо плавну появу (Fade)
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(
        opacity: animation,
        child: child,
      );
    },
    // Тривалість переходу (можеш змінити на свій смак)
    transitionDuration: const Duration(milliseconds: 400),
  ),
);
                    },
                    child: Container(
                      // Кнопка займатиме 60% ширини екрану, але не більше ніж 300 пікселів (для планшетів)
                      width: size.width * 0.6,
                      constraints: const BoxConstraints(maxWidth: 300),
                      height: 75,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.redAccent.shade700, Colors.redAccent.shade400],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        // Трохи більше заокруглення для сучасного вигляду
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.yellowAccent.withOpacity(0.7), width: 2),
                        boxShadow: [
                          BoxShadow(color: Colors.redAccent.withOpacity(0.6), blurRadius: 15, spreadRadius: 2),
                          const BoxShadow(color: Colors.black54, blurRadius: 5, offset: Offset(2, 2)),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          'ГРАТИ',
                          style: GoogleFonts.bebasNeue(
                            fontSize: 38,
                            color: Colors.white,
                            letterSpacing: 3.0,
                            shadows: const [Shadow(color: Colors.black45, blurRadius: 2)],
                          ),
                        ),
                      ),
                    ),
                  ),
                  
                  const Spacer(flex: 1),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}