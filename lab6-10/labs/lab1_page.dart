import 'package:flutter/material.dart';

class Lab1Page extends StatelessWidget {
  const Lab1Page({super.key});

  static const double a = 50.0;
  static const double b = 100.0;
  static const double c = 20.0;
  static const double d = 80.0;
  static const double i = 150.0;
  static const double n = 30.0;
  static const double p = 180.0;
  static const double r = 120.0;
  // -----------------------------

  @override
  Widget build(BuildContext context) {
    // Scaffold дає нам базове тло (за замовчуванням біле)
    return Scaffold(
      // Використовуємо Container, щоб намалювати чорну рамку, як на завданні.
      // Padding імітує відступи від країв "екрану".
      body: Container(
        margin: const EdgeInsets.all(16.0), // Відступ рамки від краю
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black, width: 2.0), // Чорна рамка
        ),
        // Stack - це віджет, який дозволяє розміщувати елементи
        // один над одним з точним позиціонуванням.
        child: Stack(
          children: <Widget>[
            //
            // --- 1. ЖОВТИЙ ВІДЖЕТ ---
            //
            Positioned(
              top: i, // top: 150
              left: n, // left: 30
              child: Container(
                height: b, // height: 100
                width: r, // width: 120
                color: Colors.yellow,
                padding: const EdgeInsets.all(8.0),
                child: const Text(
                  'Ще не вмерла Україна, і слава, і воля, ще нам, браття',
                ),
              ),
            ),

            //
            // --- 2. СИНІЙ ВІДЖЕТ ---
            //
            Positioned(
              top: a, // top: 50
              right: c, // right: 20
              child: Container(
                height: b, // height: 100
                // Примітка: В документі вказано "auto width".
                // Це неоднозначно для Positioned.
                // Я використовую 'p' (180), оскільки він виглядає
                // ширшим за жовтий блок на схемі.
                width: p, // width: 180
                color: Colors.blue.shade200, // Світло-синій
                padding: const EdgeInsets.all(8.0),
                child: const Text(
                  'Згинуть наші вороженьки, як роса на сонці, запануєм і ми, браття, у своїй сторонці.',
                ),
              ),
            ),

            //
            // --- 3. БІЛИЙ ВІДЖЕТ ---
            //
            Positioned(
              bottom: d, // bottom: 80
              right: p, // right: 180 (це відступ від правого краю)
              child: Container(
                // Примітка: "auto height" тут працює.
                // Контейнер автоматично підлаштує висоту під текст.
                width: p, // width: 180
                padding: const EdgeInsets.all(8.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  // Додаємо рамку, щоб бачити межі білого блоку
                  border: Border.all(color: Colors.black54),
                ),
                child: const Text(
                  'І покажем, що ми, браття, козацького роду.',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

}