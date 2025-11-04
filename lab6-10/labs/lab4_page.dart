import 'package:flutter/material.dart';

class Lab4Page extends StatelessWidget {
  const Lab4Page({super.key});

  // --- Значення з Лаб 2 ---
  static const double a = 10.0;
  static const double b = 25.0;
  // ------------------------

  @override
  Widget build(BuildContext context) {
    // Використовуємо Scaffold для тла
    return Scaffold(
      body: Align(
        // База з Лаб 2: Вирівнюємо по правому нижньому куту
        alignment: Alignment.bottomRight,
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
              // ЗМІНА: Замість RichText використовуємо Row з Flexible
              //
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  //
                  // 1. Гнучкий віджет (Flexible)
                  //
                  Flexible(
                    flex: 1, // Займає 1 частину гнучкого простору
                    // fit: FlexFit.loose (за замовчуванням)
                    // Дозволяє контейнеру бути меншим, якщо він хоче
                    child: Container(
                      padding: const EdgeInsets.all(8.0),
                      color: Colors.green,
                      child: const Text('Flexible (flex: 1)'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  //
                  // 2. НЕ гнучкий віджет
                  //
                  // Цей контейнер просто займе стільки місця,
                  // скільки йому потрібно для тексту.
                  Container(
                    padding: const EdgeInsets.all(8.0),
                    color: Colors.purple,
                    child: const Text(
                      'Not Flexible',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  const SizedBox(width: 8),
                  //
                  // 3. Ще один гнучкий віджет
                  //
                  Flexible(
                    flex: 2, // Займає 2 частини гнучкого простору (вдвічі більше)
                    child: Container(
                      padding: const EdgeInsets.all(8.0),
                      color: Colors.orange,
                      child: const Text('Flexible (flex: 2)'),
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