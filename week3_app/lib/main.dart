import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Profile Card Exercise'),
          centerTitle: true,
        ),
        body: Center(
          child: Container(
            width: 350,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 6,
                  offset: Offset(2, 2),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Profile Image
                const CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage(  'assets/pf.png')
                ),
                const SizedBox(height: 16),

                // Name and Info
                Text(
                  'Sitha H',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const Text(
                  'SE — Year 3',
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 24),

                
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildStat('GPA', '3.5'),
                    _buildStat('Course', '20'),
                    _buildStat('Credits', '168'),
                  ],
                ),
                const SizedBox(height: 24),

                
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                    style: ElevatedButton.styleFrom(
                    shape: const BeveledRectangleBorder(),
                  ),
                      onPressed: () {},
                      child: const Text('Edit Profile'),
                    ),
                      ElevatedButton(
                    style: ElevatedButton.styleFrom(
                    shape: const BeveledRectangleBorder(),
                  ),
                      onPressed: () {},
                      child: const Text('Settings'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }


  Widget _buildStat(String label, String count) {
    return Column(
      children: [
        Text(
          count,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: const TextStyle(color: Colors.grey),
        ),
      ],
    );
  }
}