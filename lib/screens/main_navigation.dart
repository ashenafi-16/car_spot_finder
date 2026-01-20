import 'package:flutter/material.dart';
import '../widgets/bottom_nav_bar.dart';
import 'home/home_screen.dart';
import 'search/search_screen.dart';
import 'bookings/bookings_screen.dart';
import 'profile/profile_screen.dart';

/// Main navigation - 5 tabs matching UI1
/// 0: Quick (Home), 1: Search, 2: Parking (Home), 3: Bookings, 4: Profile
class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  static _MainNavigationState? _instance;

  static void navigateToTab(int index) {
    _instance?._navigateToTabInternal(index);
  }

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 2; // Start on Parking (center)

  final List<Widget> _screens = const [
    HomeScreen(), // Quick (index 0)
    SearchScreen(), // Search (index 1)
    HomeScreen(), // Parking (index 2) - main home
    BookingsScreen(), // Bookings (index 3)
    ProfileScreen(), // Profile (index 4)
  ];

  @override
  void initState() {
    super.initState();
    MainNavigation._instance = this;
  }

  @override
  void dispose() {
    if (MainNavigation._instance == this) {
      MainNavigation._instance = null;
    }
    super.dispose();
  }

  void _onTabTapped(int index) {
    setState(() => _currentIndex = index);
  }

  void _navigateToTabInternal(int index) {
    if (index >= 0 && index < _screens.length) {
      setState(() => _currentIndex = index);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
      ),
    );
  }
}
