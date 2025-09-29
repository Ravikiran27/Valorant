import 'package:flutter/material.dart';
import '../screens/auth/login_screen.dart';
import '../screens/auth/register_screen.dart';
import '../screens/home_screen.dart';
import '../screens/matches/matches_screen.dart';
import '../screens/matches/upcoming_matches_screen.dart';
import '../screens/matches/live_matches_screen.dart';
import '../screens/matches/completed_matches_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/admin/admin_dashboard_screen.dart';
import '../screens/admin/create_match_screen.dart';
import '../screens/admin/edit_match_screen.dart';
import '../screens/admin/create_post_screen.dart';

class AppRouter {
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String matches = '/matches';
  static const String upcomingMatches = '/matches/upcoming';
  static const String liveMatches = '/matches/live';
  static const String completedMatches = '/matches/completed';
  static const String profile = '/profile';
  static const String adminDashboard = '/admin/dashboard';
  static const String createMatch = '/admin/create-match';
  static const String editMatch = '/admin/edit-match';
  static const String createPost = '/admin/create-post';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case register:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case matches:
        return MaterialPageRoute(builder: (_) => const MatchesScreen());
      case upcomingMatches:
        return MaterialPageRoute(builder: (_) => const UpcomingMatchesScreen());
      case liveMatches:
        return MaterialPageRoute(builder: (_) => const LiveMatchesScreen());
      case completedMatches:
        return MaterialPageRoute(
          builder: (_) => const CompletedMatchesScreen(),
        );
      case profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      case adminDashboard:
        return MaterialPageRoute(builder: (_) => const AdminDashboardScreen());
      case createMatch:
        return MaterialPageRoute(builder: (_) => const CreateMatchScreen());
      case editMatch:
        final matchId = settings.arguments as String?;
        return MaterialPageRoute(
          builder: (_) => EditMatchScreen(matchId: matchId ?? ''),
        );
      case createPost:
        return MaterialPageRoute(builder: (_) => const CreatePostScreen());
      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Route not found'))),
        );
    }
  }
}
