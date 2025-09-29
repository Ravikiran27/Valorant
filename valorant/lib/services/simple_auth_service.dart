import 'package:shared_preferences/shared_preferences.dart';

class SimpleAuthService {
  static const String adminEmail = 'admin@sportsmatch.com';
  static const String adminPassword = 'admin123456';
  static const String _isLoggedInKey = 'is_logged_in';
  static const String _userTypeKey = 'user_type';
  static const String _userEmailKey = 'user_email';

  // Current user session
  bool _isLoggedIn = false;
  String _userType = 'guest'; // 'guest', 'admin'
  String _userEmail = '';

  // Getters
  bool get isLoggedIn => _isLoggedIn;
  bool get isAdmin => _userType == 'admin';
  bool get isGuest => _userType == 'guest';
  String get userEmail => _userEmail;
  String get userType => _userType;

  // Initialize - Load saved session
  Future<void> initialize() async {
    final prefs = await SharedPreferences.getInstance();
    _isLoggedIn = prefs.getBool(_isLoggedInKey) ?? false;
    _userType = prefs.getString(_userTypeKey) ?? 'guest';
    _userEmail = prefs.getString(_userEmailKey) ?? '';
  }

  // Login with hardcoded admin credentials
  Future<bool> loginAdmin(String email, String password) async {
    if (email.toLowerCase() == adminEmail.toLowerCase() &&
        password == adminPassword) {
      _isLoggedIn = true;
      _userType = 'admin';
      _userEmail = adminEmail;
      await _saveSession();
      return true;
    }
    return false;
  }

  // Quick admin login
  Future<bool> quickAdminLogin() async {
    return await loginAdmin(adminEmail, adminPassword);
  }

  // Logout
  Future<void> logout() async {
    _isLoggedIn = false;
    _userType = 'guest';
    _userEmail = '';
    await _saveSession();
  }

  // Continue as guest
  void continueAsGuest() {
    _isLoggedIn = false;
    _userType = 'guest';
    _userEmail = '';
  }

  // Save session to local storage
  Future<void> _saveSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_isLoggedInKey, _isLoggedIn);
    await prefs.setString(_userTypeKey, _userType);
    await prefs.setString(_userEmailKey, _userEmail);
  }

  // Clear session
  Future<void> clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_isLoggedInKey);
    await prefs.remove(_userTypeKey);
    await prefs.remove(_userEmailKey);
    continueAsGuest();
  }

  // Generate unique user ID for Firestore (based on email)
  String get userId {
    if (_userType == 'admin') {
      return 'admin_user';
    }
    return 'guest_user';
  }

  // Get display name
  String get displayName {
    if (_userType == 'admin') {
      return 'System Administrator';
    }
    return 'Guest User';
  }
}
