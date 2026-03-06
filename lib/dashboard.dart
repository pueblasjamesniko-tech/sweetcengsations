import 'package:flutter/material.dart';
import 'home.dart';
import 'screens/categories.dart';
import 'profile.dart';

class Dashboard extends StatefulWidget {
  final String? username;

  Dashboard({this.username});

  @override
  _DashboardState createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  int _selectedIndex = 0;

  final Color cream = Color(0xFFFFF5E1);
  final Color mochaBrown = Color(0xFF4B3621);
  final Color mochaBrownLight = Color(0xFF6B4F36);

  final List<Widget> _tabs = [
    Home(), // Tab 1: API / Random Food
    Categories(), // Tab 2: Categories
    Profile(), // Tab 3: Profile / About
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      appBar: AppBar(
        title: Text('Sweet Cengsations', style: TextStyle(color: mochaBrown)),
        backgroundColor: cream,
        elevation: 0,
        iconTheme: IconThemeData(color: mochaBrown),
      ),
      body: _tabs[_selectedIndex], // show selected tab
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: cream,
        elevation: 0,
        selectedItemColor: mochaBrown,
        unselectedItemColor: mochaBrownLight,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: 'Categories',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
