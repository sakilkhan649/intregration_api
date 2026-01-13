import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesHelper {
  // টোকেন সেভ করার জন্য ফাংশন
  static Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('auth_token', token);
  }

  // টোকেন রিট্রিভ করার জন্য ফাংশন
  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token');
  }

  // টোকেন ডিলিট করার জন্য ফাংশন
  static Future<void> removeToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
  }

  // টোকেন চেক করার ফাংশন (অ্যাপের শুরুর দিকে)
  static Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }
}
