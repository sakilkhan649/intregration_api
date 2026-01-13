import 'package:get/get.dart';
import '../helpers/shared_preferences_helper.dart';
import '../screens/home_screen.dart';
import '../screens/login_screen.dart';
import '../services/api_service.dart';

class HomeController extends GetxController {
  var isLoggedIn = false.obs;
  var token = ''.obs;
  var username = ''.obs;

  final ApiService apiService = ApiService();

  // Login Function
  void login(String username, String password) async {
    try {
      var response = await apiService.login(
        username,
        password,
      ); // API call with connection check
      token.value = await SharedPreferencesHelper.getToken() ?? '';
      this.username.value = username;
      isLoggedIn.value = true;
      Get.offAll(HomeScreen()); // Login successful, navigate to HomeScreen
    } catch (e) {
      Get.snackbar(
        "Login Error",
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // Logout Function
  void logout() async {
    try {
      await apiService.logout(); // API call with connection check
      token.value = '';
      isLoggedIn.value = false;
      Get.offAll(LoginScreen()); // Logout successful, navigate to LoginScreen
    } catch (e) {
      Get.snackbar(
        "Logout Error",
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
}
