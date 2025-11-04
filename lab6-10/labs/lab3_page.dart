import 'package:flutter/material.dart';

class Lab3Page extends StatelessWidget {
  const Lab3Page({super.key});


  // --- Значення з минулої лабораторної ---
  static const double a = 10.0;
  static const double b = 25.0;
  // --------------------------------------

  @override
  Widget build(BuildContext context) {
    // Використовуємо Scaffold для тла
    return Scaffold(
      body: Align( // Використовуємо Align для позиціонування
        // ЗМІНА 1: Вирівнюємо по лівому верхньому куту
        alignment: Alignment.topLeft,
        child: Container(
          // 'margin' залишаємо, щоб був невеликий відступ від країв екрану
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
              padding: const EdgeInsets.all(8.0), // Невеликий внутрішній відступ
              //
              // ЗМІНА 2: Замість RichText використовуємо Row з Expanded
              //
              child: Row(
                // `mainAxisSize: MainAxisSize.max` (за замовчуванням)
                // змушує Row зайняти всю доступну ширину.
                children: <Widget>[
                  // Перший віджет, який розширюється
                  Expanded(
                    flex: 1, // Займає 1 частину доступного простору
                    child: Container(
                      padding: const EdgeInsets.all(8.0),
                      color: Colors.green, // Для наочності
                      child: const Text(
                        'Текст 1',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8), // Відступ між елементами
                  // Другий віджет, який розширюється
                  Expanded(
                    flex: 1, // Займає 1 частину доступного простору
                    child: Container(
                      padding: const EdgeInsets.all(8.0),
                      color: Colors.orange, // Для наочності
                      child: const Text(
                        'Текст 2',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8), // Відступ між елементами
                  // Третій віджет, який розширюється
                  Expanded(
                    flex: 2, // Займає 2 частини простору (буде вдвічі ширший)
                    child: Container(
                      padding: const EdgeInsets.all(8.0),
                      color: Colors.purple, // Для наочності
                      child: const Text(
                        'Текст 3',
                        textAlign: TextAlign.center,
        
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

}