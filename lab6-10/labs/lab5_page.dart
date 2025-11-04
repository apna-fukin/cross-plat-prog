import 'package:flutter/material.dart';

// Невеликий клас (модель) для зберігання даних про країну
class _EuropeanCountry {
  final String name;
  final Color flagColor; // Використовуємо колір як заглушку для прапора

  const _EuropeanCountry({required this.name, required this.flagColor});
}

// Наш список країн для GridView
// (Ви можете легко додати сюди більше країн)
final List<_EuropeanCountry> _countriesList = [
  const _EuropeanCountry(name: 'Україна', flagColor: Colors.blue),
  const _EuropeanCountry(name: 'Польща', flagColor: Colors.red),
  const _EuropeanCountry(name: 'Німеччина', flagColor: Colors.black),
  const _EuropeanCountry(name: 'Франція', flagColor: Colors.indigo),
  const _EuropeanCountry(name: 'Італія', flagColor: Colors.green),
  const _EuropeanCountry(name: 'Іспанія', flagColor: Colors.orange),
  const _EuropeanCountry(name: 'Швеція', flagColor: Colors.lightBlue),
  const _EuropeanCountry(name: 'Греція', flagColor: Colors.cyan),
];

class Lab5Page extends StatelessWidget {
  const Lab5Page({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Використовуємо GridView.count, як вказано в завданні
      body: GridView.count(
        // Ключовий параметр: 2 колонки
        crossAxisCount: 2,
        padding: const EdgeInsets.all(10.0), // Відступи навколо всієї сітки
        crossAxisSpacing: 10.0, // Горизонтальні відступи між картками
        mainAxisSpacing: 10.0, // Вертикальні відступи між картками

        // Генеруємо список віджетів (карток) з нашого списку даних
        children: _countriesList.map((country) {
          return _buildCountryCard(context, country);
        }).toList(),
      ),
    );
  }

  /// Допоміжна функція для побудови однієї картки країни
  Widget _buildCountryCard(BuildContext context, _EuropeanCountry country) {
    return Card(
      elevation: 3.0, // Невелика тінь для картки
      clipBehavior: Clip.antiAlias, // Обрізати вміст по формі картки
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0), // Округлені кути
      ),
      child: Column(
        // `CrossAxisAlignment.stretch` розтягує дочірні
        // елементи на всю ширину картки
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // 1. "Прапор" (наша заглушка з кольором)
          Container(
            height: 100, // Фіксована висота для "прапора"
            color: country.flagColor,
            // Можна додати іконку, якщо хочете
            child: const Icon(Icons.flag, color: Colors.white70, size: 40),
          ),

          // 2. Назва країни
          // `Expanded` гарантує, що текст займе
          // решту місця і буде вирівняний по центру
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Text(
                  country.name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}