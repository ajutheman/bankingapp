import 'package:bankingapp/screens/agent_services_screen.dart';
import 'package:flutter/material.dart';


import 'HistoryScreen.dart';
import 'ProfileScreen.dart';
import 'deposits_screen.dart';

class HomeAgentScreen extends StatefulWidget {
  const HomeAgentScreen({super.key});

  @override
  State<HomeAgentScreen> createState() => _HomeAgentScreenState();
}

class _HomeAgentScreenState extends State<HomeAgentScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    AgentServicesScreen(),
    DepositsScreen(),
    HistoryScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) {
          setState(() => _currentIndex = i);
        },
        selectedItemColor: Colors.purple,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.account_balance), label: 'Deposits'),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: 'History'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
