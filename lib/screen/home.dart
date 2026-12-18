import 'package:flutter/material.dart';
import 'package:my_app/components/mood_selector.dart';
import 'package:my_app/components/namedContainer.dart';

class HomePage extends StatelessWidget {
  final bool isDarkMode;
  final void Function() onToggleTheme;
  final Widget someBar;

  const HomePage({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
    required this.someBar,
  });

  void doSomething() {
    print("Bla bla");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text("Profile"),
        actions: [
          IconButton(
            icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: onToggleTheme,
          ),
        ],
        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: doSomething,
        ),
      ),
      body: Column(
        children: [
          const SizedBox(height: 30),

          // Profile picture
          const CircleAvatar(
            radius: 50,
            backgroundImage: AssetImage('assets/photo.jpeg'),
          ),

          const SizedBox(height: 10),

          // Profile name
          const Text(
            "Ziyan",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          // Student badge
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 4,
            ),
            decoration: BoxDecoration(
              color: Colors.grey[400],
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.school,
                  size: 17,
                  color: Colors.yellow,
                ),
                SizedBox(width: 4),
                Text(
                  "Student",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 40),

          const MoodSelector(),

          const SizedBox(height: 40),

          // Four reusable blocks
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Block(
                  title: "Ziyan",
                  image: "assets/photo.jpeg",
                  colour: Colors.green,
                  number: 19,
                ),
                Block(
                  title: "Ziyan",
                  image: "assets/photo.jpeg",
                  colour: Colors.green,
                ),
                Block(
                  title: "Ziyan",
                  image: "assets/photo.jpeg",
                  colour: Colors.blue,
                ),
                Block(
                  title: "Ziyan",
                  image: "assets/photo.jpeg",
                  colour: Colors.purpleAccent,
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: someBar,
    );
  }
}
