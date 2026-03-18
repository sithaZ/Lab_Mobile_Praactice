import 'package:flutter/material.dart';

void main() {
  runApp(const DashboardApp());
}

class DashboardApp extends StatelessWidget {
  const DashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Dashboard"),
        ),
        body: Column(
          children: [

            // Greeting text
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                "Hello, Students!",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            // Row with 2 cards
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [

                  // First card
                  Expanded(
                    child: Stack(
                      children: [
                        Card(
                          color: Colors.blue.shade100,
                          child: const SizedBox(
                            height: 120,
                          ),
                        ),
                        const Positioned(
                          top: 10,
                          right: 10,
                          child: Icon(
                            Icons.school,
                            size: 40,
                            color: Colors.blue,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 12),

                  // Second card
                  Expanded(
                    child: Stack(
                      children: [
                        Card(
                          color: Colors.green.shade100,
                          child: const SizedBox(
                            height: 120,
                          ),
                        ),
                        const Positioned(
                          top: 10,
                          right: 120,
                          child: Icon(
                            Icons.book,
                            size: 40,
                            color: Colors.green,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Bottom list section
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.history),
                    title: Text("Recent Activity"),
                  ),
                  ListTile(
                    leading: Icon(Icons.assignment),
                    title: Text("Assignments"),
                  ),
                  ListTile(
                    leading: Icon(Icons.settings),
                    title: Text("Settings"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}