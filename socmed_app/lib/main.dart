import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

import 'screens/user_profile_screen.dart';
import 'screens/chat_screen.dart';
import 'screens/settings_screen.dart'; // Added Settings import
import 'theme/app_theme.dart';

void main() {
  runApp(const SocMedApp());
}

class SocMedApp extends StatelessWidget {
  const SocMedApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AMC SocMed',
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: AppTheme.purple,
        scaffoldBackgroundColor: AppTheme.bgDark,
        fontFamily: 'Inter',
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  // Reordered: Home(0), Chat(1), Profile(2), Videos(3), Settings(4)
  final List<Widget> _screens = [
    const HomeScreen(),
    const ChatScreen(),
    const UserProfileScreen(),
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppTheme.bgDark,
          border: Border(top: BorderSide(color: Colors.white.withOpacity(0.05))),
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) => setState(() => _selectedIndex = index),
          type: BottomNavigationBarType.fixed,
          backgroundColor: AppTheme.bgDark,
          selectedItemColor: AppTheme.purpleLight,
          unselectedItemColor: Colors.white24,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_rounded), label: 'Chat'),
            BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: 'Profile'),
            BottomNavigationBarItem(icon: Icon(Icons.settings_rounded), label: 'Settings'),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, int index) {
    bool isSelected = _selectedIndex == index;
    return IconButton(
      icon: Icon(
        icon,
        color: isSelected ? AppTheme.purpleLight : Colors.white24,
      ),
      onPressed: () => setState(() => _selectedIndex = index),
    );
  }
}