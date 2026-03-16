import 'package:flutter/material.dart';
import 'package:repository_template/screens/home_screen.dart';
import 'package:repository_template/screens/gallery_screen.dart';
import 'package:repository_template/screens/todo_screen.dart';
import 'package:repository_template/ui/screens/gallery_screen.dart';

class EntryPoint extends StatefulWidget {
  const EntryPoint({super.key});

  @override
  State<EntryPoint> createState() => _EntryPointState();
}

class _EntryPointState extends State<EntryPoint> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const GalleryScreen(),
    const TodoScreen(),
  ];

  final List<String> _titles = ['Галерея', 'Список дел'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.photo_library),
            label: 'Галерея',
          ),
          NavigationDestination(
            icon: Icon(Icons.list),
            label: 'Задачи',
          ),
        ],
      ),
    );
  }
}