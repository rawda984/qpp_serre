import 'package:get/get.dart';
import '../../../service/api_service.dart';

class YieldController extends GetxController {
  final nbPlants = 0.0.obs;
  final cropType = 'Tomato'.obs;
  final estimatedYield = 0.0.obs;
  final isLoading = false.obs;

  final varieties = ["Tomato", "Lettuce", "Pepper"];

  Future<void> calculateYield() async {
    isLoading.value = true;
    try {
      final result = await ApiService.predictYield(
        nbPlants: nbPlants.value.toInt(),
        varieteCode: varieties.indexOf(cropType.value),
      );
      estimatedYield.value = (result['estimated_yield_kg'] as num).toDouble();
    } catch (e) {
      print("Error calculating yield: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
