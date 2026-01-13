import 'package:connectivity_plus/connectivity_plus.dart';

class ApiChecker {
  // ইন্টারনেট কানেক্টিভিটি চেক করার ফাংশন
  static Future<bool> isConnected() async {
    var connectivityResult = await (Connectivity().checkConnectivity());

    if (connectivityResult == ConnectivityResult.none) {
      return false; // কোনো ইন্টারনেট কানেকশন পাওয়া যায়নি
    } else {
      return true; // ইন্টারনেট কানেকশন সক্রিয়
    }
  }
}
