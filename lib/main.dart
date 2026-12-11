import 'package:flutter/material.dart';
import 'package:my_app/screen/home.dart';

void main() {
  runApp(const Ziyan());
}

class Ziyan extends StatefulWidget {
  const Ziyan({super.key});

  @override
  State<Ziyan> createState() => _ZiyanState();
}

class _ZiyanState extends State<Ziyan> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme() {
    setState(() {
      if (_themeMode == ThemeMode.light) {
        _themeMode = ThemeMode.dark;
      } else {
        _themeMode = ThemeMode.light;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: _themeMode,
      home: HomePage(
        isDarkMode: _themeMode == ThemeMode.dark,
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}
