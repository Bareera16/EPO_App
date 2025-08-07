import 'dart:convert';
import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages
import 'package:http/http.dart' as http;

class AuthProvider extends ChangeNotifier {
  static const String _baseUrl = 'http://127.0.0.1:8000'; // Updated to use your PC's local IP
  bool _isAuthenticated = false;
  bool _isLoading = false;
  String _errorMessage = '';
  String? _token;
  String? _userName;
  String? _userEmail;
  String? _userRole;

  bool get isAuthenticated => _isAuthenticated;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;
  String? get token => _token;
  String? get userName => _userName;
  String? get userEmail => _userEmail;
  String? get userRole => _userRole;

  Future<void> signUp(String name, String email, String password, {String role = 'buyer'}) async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/api/register'),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'name': name,
          'email': email,
          'role': role,
          'password': password,
          'password_confirmation': password,
        }),
      );

      if (response.statusCode == 201) {
        final data = jsonDecode(response.body);
        _isAuthenticated = true;
        _token = data['token'];
        _userName = name;
        _userEmail = email;
        _userRole = role;
        _errorMessage = '';
      } else {
        final data = jsonDecode(response.body);
        _errorMessage = data['message'] ?? 'Signup failed';
        _isAuthenticated = false;
      }
    } catch (e) {
      _errorMessage = e.toString();
      _isAuthenticated = false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> signIn(String email, String password, {String role = 'buyer'}) async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/api/login'),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'email': email,
          'password': password,
          'role': role,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        _isAuthenticated = true;
        _token = data['token'];
        // Extract user data from response
        if (data['user'] != null) {
          _userName = data['user']['name'] ?? email.split('@')[0]; // Fallback to email prefix
          _userEmail = data['user']['email'] ?? email;
          _userRole = data['user']['role'] ?? 'user';
        } else {
          // Fallback if user data is not in response
          _userName = email.split('@')[0]; // Use email prefix as name
          _userEmail = email;
          _userRole = 'user';
        }
        _errorMessage = '';
      } else {
        final data = jsonDecode(response.body);
        _errorMessage = data['message'] ?? 'Login failed';
        _isAuthenticated = false;
      }
    } catch (e) {
      _errorMessage = e.toString();
      _isAuthenticated = false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void signOut() {
    _isAuthenticated = false;
    _token = null;
    _userName = null;
    _userEmail = null;
    _userRole = null;
    notifyListeners();
  }

  // Method to update user profile locally
  void updateUserProfile({String? name, String? email, String? password}) {
    if (name != null) _userName = name;
    if (email != null) _userEmail = email;
    // Note: Password update would typically require a separate API call
    // For now, we'll just update the local state
    notifyListeners();
  }

  // Method to update password (for future API integration)
  Future<void> updatePassword(String newPassword) async {
    if (_token == null) return;

    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/api/update-password'),
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_token',
        },
        body: jsonEncode({
          'password': newPassword,
          'password_confirmation': newPassword,
        }),
      );

      if (response.statusCode == 200) {
        // Password updated successfully
        print('Password updated successfully');
      } else {
        final data = jsonDecode(response.body);
        _errorMessage = data['message'] ?? 'Password update failed';
        notifyListeners();
      }
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  // Method to fetch user profile from server
  Future<void> fetchUserProfile() async {
    if (_token == null) return;

    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/api/user'),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $_token',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['user'] != null) {
          _userName = data['user']['name'];
          _userEmail = data['user']['email'];
          _userRole = data['user']['role'];
          notifyListeners();
        }
      }
    } catch (e) {
      // Handle error silently or log it
      print('Error fetching user profile: $e');
    }
  }
}
