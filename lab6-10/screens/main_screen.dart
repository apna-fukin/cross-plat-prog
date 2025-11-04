import 'package:flutter/material.dart';
import '../labs/lab1_page.dart'; // Імпортуємо кожну сторінку
import '../labs/lab2_page.dart';
import '../labs/lab3_page.dart';
import '../labs/lab4_page.dart';
import '../labs/lab5_page.dart';


class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  // Змінна, яка зберігає номер обраної лабораторної (починаючи з 0)
  int _selectedIndex = 0;

  // Список віджетів (сторінок) для кожної лабораторної
  static const List<Widget> _labPages = <Widget>[
    Lab1Page(), // Ваша реалізація Лаб. 1
    Lab2Page(), // Ваша реалізація Лаб. 2
    Lab3Page(), // Ваша реалізація Лаб. 3
    Lab4Page(), // Ваша реалізація Лаб. 4
    Lab5Page(), // Ваша реалізація Лаб. 5
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Вибір лабораторної роботи'),
      ),
      body: Row(
        children: <Widget>[
          // 1. НАШ СЕЛЕКТОР (Навігаційна панель)
          NavigationRail(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (int index) {
              // Оновлюємо стан, щоб перебудувати екран з новим вмістом
              setState(() {
                _selectedIndex = index;
              });
            },
            labelType: NavigationRailLabelType.all, // Показувати підписи
            destinations: const <NavigationRailDestination>[
              NavigationRailDestination(
                icon: Icon(Icons.looks_one_outlined),
                selectedIcon: Icon(Icons.looks_one),
                label: Text('Лаб. 1'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.looks_two_outlined),
                selectedIcon: Icon(Icons.looks_two),
                label: Text('Лаб. 2'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.looks_3_outlined),
                selectedIcon: Icon(Icons.looks_3),
                label: Text('Лаб. 3'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.looks_4_outlined),
                selectedIcon: Icon(Icons.looks_4),
                label: Text('Лаб. 4'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.looks_5_outlined),
                selectedIcon: Icon(Icons.looks_5),
                label: Text('Лаб. 5'),
              ),
            ],
          ),
          const VerticalDivider(thickness: 1, width: 1), // Розділювач

          // 2. ВМІСТ (Обрана лабораторна)
          // Expanded гарантує, що вміст заповнить решту екрану
          Expanded(
            child: _labPages[_selectedIndex],
          ),
        ],
      ),
    );
  }
}