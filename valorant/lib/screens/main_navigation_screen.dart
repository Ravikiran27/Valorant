import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/simple_auth_service.dart';
import 'home_screen.dart';
import 'matches/matches_screen.dart';
import 'profile_screen.dart';
import 'admin/admin_dashboard_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;
  bool _isAdmin = false;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _initializeAuth();
  }

  Future<void> _initializeAuth() async {
    try {
      final authService = Provider.of<SimpleAuthService>(
        context,
        listen: false,
      );
      await authService.initialize();

      setState(() {
        _isAdmin = authService.isAdmin;
        _isLoading = false;
      });
    } catch (e) {
      // On error, assume guest user
      setState(() {
        _isAdmin = false;
        _isLoading = false;
      });
    }
  }

  List<Widget> get _pages {
    List<Widget> pages = [
      const HomeScreen(),
      const MatchesScreen(),
      const ProfileScreen(),
    ];

    if (_isAdmin) {
      pages.add(const AdminDashboardScreen());
    }

    return pages;
  }

  List<BottomNavigationBarItem> get _navigationItems {
    List<BottomNavigationBarItem> items = [
      const BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
      const BottomNavigationBarItem(
        icon: Icon(Icons.sports_soccer),
        label: 'Matches',
      ),
      const BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
    ];

    if (_isAdmin) {
      items.add(
        const BottomNavigationBarItem(
          icon: Icon(Icons.admin_panel_settings),
          label: 'Admin',
        ),
      );
    }

    return items;
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircularProgressIndicator(),
              const SizedBox(height: 16),
              const Text('Loading SportsMatch Manager...'),
              const SizedBox(height: 8),
              const Text(
                'Checking user permissions',
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    _isAdmin = false;
                    _isLoading = false;
                  });
                },
                child: const Text('Continue as Guest'),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: _pages),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Theme.of(context).primaryColor,
        unselectedItemColor: Colors.grey,
        items: _navigationItems,
      ),
    );
  }
}
