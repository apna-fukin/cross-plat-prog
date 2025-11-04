import 'package:flutter/material.dart';

class Lab2Page extends StatelessWidget {
  const Lab2Page({super.key});



  // --- Значення з Варіанту 3 ---
  static const double a = 10.0;
  static const double b = 25.0;
  static const double c = 55.0;
  // -----------------------------

  @override
  Widget build(BuildContext context) {
    // Використовуємо Scaffold для тла та Center для вирівнювання
    return Scaffold(
      body: Center(
        // 'margin' додано, щоб контейнери не прилипали до країв екрану
        child: Container(
          margin: const EdgeInsets.all(20.0),
          color: Colors.yellow,
          // 1. Жовтий контейнер з внутрішнім відступом 'a'
          padding: const EdgeInsets.all(a), // a = 10
          child: Container(
            color: Colors.red,
            // 2. Червоний контейнер з внутрішнім відступом 'b'
            padding: const EdgeInsets.all(b), // b = 25
            child: Container(
              color: Colors.blue,
              // 3. Синій контейнер. Згідно зі схемою, 'c' - це
              //    відступ лише зверху для тексту.
              //    Ми додамо симетричні відступи, щоб було гарно.
              padding: const EdgeInsets.only(
                top: c,    // c = 55
                left: b,   // Використаємо 'b' для лівого відступу
                bottom: c, // c = 55
                right: b,  // b = 25
              ),
              // Віджет, вказаний у завданні
              child: RichText(
                text: const TextSpan(
                  // Стиль за замовчуванням для всього тексту
                  style: TextStyle(
                    fontSize: 24,
                    color: Colors.black, // На скріні текст чорний
                  ),
                  children: <TextSpan>[
                    // Перша частина тексту зі своїм стилем
                    TextSpan(
                      text: 'SLAVA ',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 26,
                      ),
                    ),
                    // Друга частина тексту зі своїм стилем
                    TextSpan(
                      text: 'UKRAINI',
                      style: TextStyle(
                        fontStyle: FontStyle.italic,
                        fontSize: 26,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

}