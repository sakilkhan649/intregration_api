import 'dart:convert';
import 'package:http/http.dart' as http;
import '../helpers/shared_preferences_helper.dart';
import 'api_checker.dart';  // ApiChecker ইম্পোর্ট

class ApiService {
  final String baseUrl = "https://example.com/api";  // আপনার API URL দিন

  // API Endpoint for Login
  Future<Map<String, dynamic>> login(String username, String password) async {
    // ইন্টারনেট কানেক্টিভিটি চেক
    bool isConnected = await ApiChecker.isConnected();  // এখানে ApiChecker কল করা হচ্ছে
    if (!isConnected) {
      throw Exception('No internet connection');
    }

    final response = await http.post(
      Uri.parse('$baseUrl/login'),
      body: json.encode({
        'username': username,
        'password': password,
      }),
      headers: {"Content-Type": "application/json"},
    );

    if (response.statusCode == 200) {
      var responseData = json.decode(response.body);
      String token = responseData['token']; // টোকেন বের করা

      // SharedPreferencesHelper ব্যবহার করে টোকেন সেভ করা
      await SharedPreferencesHelper.saveToken(token);
      return responseData;
    } else {
      throw Exception('Login failed: ${response.statusCode}');
    }
  }

  // API Endpoint for Logout
  Future<void> logout() async {
    bool isConnected = await ApiChecker.isConnected();  // এখানে ApiChecker কল করা হচ্ছে
    if (!isConnected) {
      throw Exception('No internet connection');
    }

    // SharedPreferencesHelper ব্যবহার করে টোকেন ডিলিট করা
    await SharedPreferencesHelper.removeToken();
  }

  // API Endpoint for fetching user data
  Future<Map<String, dynamic>> getUserData() async {
    bool isConnected = await ApiChecker.isConnected();  // এখানে ApiChecker কল করা হচ্ছে
    if (!isConnected) {
      throw Exception('No internet connection');
    }

    final token = await SharedPreferencesHelper.getToken();

    if (token == null || token.isEmpty) {
      throw Exception("No token found. Please log in first.");
    }

    final response = await http.get(
      Uri.parse('$baseUrl/user'),
      headers: {
        'Authorization': 'Bearer $token',
        "Content-Type": "application/json"
      },
    );

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to fetch user data: ${response.statusCode}');
    }
  }
}
