import 'package:get/get.dart';
import 'dart:async';
import 'dart:math';
import '../../../service/api_service.dart';

class DashboardController extends GetxController {
  final temperature = 24.0.obs;
  final humidity = 65.0.obs;
  final soilMoisture = 45.0.obs;
  final externalTemperature = 22.0.obs;
  final waterLevel = 80.0.obs;
  final growthPhase = 'Floraison'.obs;
  final cropVariety = 'Tomato'.obs;

  final isWatering = false.obs;
  final isVentilating = false.obs;
  final isMisting = false.obs;

  final recommendedActionText = "Analyse en cours...".obs;
  final recommendedActionCode = 0.obs;

  final phases = ["Semis", "Croissance", "Floraison", "Récolte"];
  final varieties = ["Tomato", "Lettuce", "Pepper"];

  @override
  void onInit() {
    super.onInit();
    _startSimulatedData();
    // Initial fetch
    fetchRecommendation();
  }

  Future<void> fetchRecommendation() async {
    try {
      final result = await ApiService.predictControl(
        tempSerre: temperature.value,
        tempExt: externalTemperature.value,
        humidite: humidity.value,
        niveauEau: waterLevel.value,
        phase: phases.indexOf(growthPhase.value),
        variete: varieties.indexOf(cropVariety.value),
      );

      recommendedActionText.value = result['action'] ?? "Tout est normal";

      // Map text back to code for UI if needed, or update API to return code
      if (recommendedActionText.value.contains("VENTILATEUR"))
        recommendedActionCode.value = 1;
      else if (recommendedActionText.value.contains("POMPE"))
        recommendedActionCode.value = 2;
      else if (recommendedActionText.value.contains("BRUMISATION"))
        recommendedActionCode.value = 3;
      else
        recommendedActionCode.value = 0;
    } catch (e) {
      print("Error fetching recommendation: $e");
    }
  }

  void _startSimulatedData() {
    Timer.periodic(const Duration(seconds: 5), (timer) {
      temperature.value += (Random().nextDouble() - 0.5);
      humidity.value += (Random().nextDouble() - 0.5);
      soilMoisture.value += (Random().nextDouble() - 0.5);
      externalTemperature.value += (Random().nextDouble() - 0.5);
      waterLevel.value += (Random().nextDouble() - 1.0);
      if (waterLevel.value < 10) waterLevel.value = 100;

      fetchRecommendation();
    });
  }

  void toggleWatering() => isWatering.toggle();
  void toggleVentilation() => isVentilating.toggle();
  void toggleMisting() => isMisting.toggle();
}
