import 'package:get/get.dart';
import '../controllers/home_controller.dart';
import '../../dashboard/controllers/dashboard_controller.dart';
import '../../chatbot/controllers/chatbot_controller.dart';
import '../../yield/controllers/yield_controller.dart';
import '../../scan/controllers/scan_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController());
    Get.lazyPut<DashboardController>(() => DashboardController());
    Get.lazyPut<ChatbotController>(() => ChatbotController());
    Get.lazyPut<YieldController>(() => YieldController());
    Get.lazyPut<ScanController>(() => ScanController());
  }
}
