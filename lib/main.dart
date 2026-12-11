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
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}
