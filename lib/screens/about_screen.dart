import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('About DishQuest')),
        body: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(75),
                child: Image.asset(
                  'assets/images/profile.jpg',
                  width: 150,
                  height: 150,
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter,
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Sonar Sazib',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Text(
              'Student Developer',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            const Card(
              elevation: 0,
              child: ListTile(
                leading: Icon(Icons.badge_outlined),
                title: Text('2024691123'),
                subtitle: Text('Student ID'),
              ),
            ),
            const Card(
              elevation: 0,
              child: ListTile(
                leading: Icon(Icons.restaurant_menu),
                title: Text('DishQuest'),
                subtitle: Text('Version 1.0.0'),
              ),
            ),
          ],
        ),
      );
}
