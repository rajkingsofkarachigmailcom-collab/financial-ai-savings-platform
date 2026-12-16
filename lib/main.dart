
import 'package:flutter/material.dart';

void main() {
  runApp(const FinancialAIApp());
}

class FinancialAIApp extends StatelessWidget {
  const FinancialAIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FINANCIAL AI SAVINGS PLATFORM',
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF1769E0),
        scaffoldBackgroundColor: const Color(0xFFF3F6FC),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF102B55),
        foregroundColor: Colors.white,
        title: const Text('FINANCIAL AI'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Welcome!',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF102B55),
            ),
          ),
          const SizedBox(height: 8),
          const Text('Your savings journey starts here.'),
          const SizedBox(height: 24),
          Card(
            color: const Color(0xFF102B55),
            child: const Padding(
              padding: EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'My Virtual Savings',
                    style: TextStyle(color: Colors.white70),
                  ),
                  SizedBox(height: 12),
                  Text(
                    '₹0.00',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Demo tracking only',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          featureCard(Icons.savings, 'Savings Tracker'),
          featureCard(Icons.smart_toy, 'AI Assistant'),
          featureCard(Icons.emoji_events, 'Gaming Challenges'),
          featureCard(Icons.people, 'Community'),
          featureCard(Icons.video_library, 'Creator Videos'),
        ],
      ),
    );
  }

  Widget featureCard(IconData icon, String title) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF1769E0)),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}
