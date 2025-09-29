import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  // Try different URLs based on your setup:
  static const String baseUrl = 'http://10.0.2.2:8000/api'; // For Android emulator
  // static const String baseUrl = 'http://10.0.2.2:8000/api'; // Alternative for Android emulator
  // static const String baseUrl = 'http://localhost:8000/api'; // For iOS simulator

  static Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      print('Attempting login to: $baseUrl/login'); // Debug log

      final response = await http.post(
        Uri.parse('$baseUrl/login'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json', // This is important!
        },
        body: jsonEncode({
          'email': email,
          'password': password,
        }),
      );

      print('Response status: ${response.statusCode}'); // Debug log
      print('Response body: ${response.body}'); // Debug log

      // Check if response is JSON
      if (response.headers['content-type']?.contains('application/json') != true) {
        return {
          'success': false,
          'data': {'message': 'Server returned non-JSON response: ${response.body}'},
          'statusCode': response.statusCode,
        };
      }

      return {
        'success': response.statusCode == 201,
        'data': jsonDecode(response.body),
        'statusCode': response.statusCode,
      };
    } catch (e) {
      print('Login error: $e'); // Debug log
      return {
        'success': false,
        'data': {'message': 'Connection error: $e'},
        'statusCode': 0,
      };
    }
  }

  static Future<Map<String, dynamic>> register(String name, String email, String password, String confirmPassword) async {
    try {
      print('Attempting register to: $baseUrl/register'); // Debug log

      final response = await http.post(
        Uri.parse('$baseUrl/register'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json', // This is important!
        },
        body: jsonEncode({
          'name': name,
          'email': email,
          'password': password,
          'password_confirmation': confirmPassword,
        }),
      );

      print('Response status: ${response.statusCode}'); // Debug log
      print('Response body: ${response.body}'); // Debug log

      // Check if response is JSON
      if (response.headers['content-type']?.contains('application/json') != true) {
        return {
          'success': false,
          'data': {'message': 'Server returned non-JSON response. Response: ${response.body}'},
          'statusCode': response.statusCode,
        };
      }

      return {
        'success': response.statusCode == 201,
        'data': jsonDecode(response.body),
        'statusCode': response.statusCode,
      };
    } catch (e) {
      print('Register error: $e'); // Debug log
      return {
        'success': false,
        'data': {'message': 'Connection error: $e'},
        'statusCode': 0,
      };
    }
  }

  static Future<Map<String, dynamic>> forgotPassword(String email) async {
    try {
      print('Attempting forgot password to: $baseUrl/forgot-password'); // Debug log

      final response = await http.post(
        Uri.parse('$baseUrl/forgot-password'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json', // This is important!
        },
        body: jsonEncode({'email': email}),
      );

      print('Response status: ${response.statusCode}'); // Debug log
      print('Response body: ${response.body}'); // Debug log

      // Check if response is JSON
      if (response.headers['content-type']?.contains('application/json') != true) {
        return {
          'success': false,
          'data': {'message': 'Server returned non-JSON response: ${response.body}'},
          'statusCode': response.statusCode,
        };
      }

      return {
        'success': response.statusCode == 200,
        'data': jsonDecode(response.body),
        'statusCode': response.statusCode,
      };
    } catch (e) {
      print('Forgot password error: $e'); // Debug log
      return {
        'success': false,
        'data': {'message': 'Connection error: $e'},
        'statusCode': 0,
      };
    }
  }

  static Future<void> saveToken(String token) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', token);
  }

  static Future<String?> getToken() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  static Future<void> removeToken() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
  }
}