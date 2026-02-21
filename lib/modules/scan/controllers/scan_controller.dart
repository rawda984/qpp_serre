import 'package:get/get.dart';
import 'package:file_picker/file_picker.dart';
import 'dart:typed_data';
import '../../../service/api_service.dart';

class ScanController extends GetxController {
  final selectedFile = Rxn<PlatformFile>();
  final isAnalyzing = false.obs;
  final analysisResult = ''.obs;

  Future<void> pickImage() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.image,
        withData: true, // Necessary for Web
      );

      if (result != null) {
        selectedFile.value = result.files.first;
        analyzeImage();
      }
    } catch (e) {
      print("Error picking file: $e");
    }
  }

  Future<void> analyzeImage() async {
    if (selectedFile.value == null || selectedFile.value!.bytes == null) return;

    isAnalyzing.value = true;
    analysisResult.value = '';

    try {
      final result = await ApiService.detectDisease(
        fileName: selectedFile.value!.name,
        bytes: selectedFile.value!.bytes!,
      );

      final disease = result['disease'] ?? "Inconnu";
      final confidence = result['confidence'] ?? "0%";
      final advice = result['advice'] ?? "";

      analysisResult.value =
          "Maladie : $disease ($confidence)\nConseil : $advice";
    } catch (e) {
      analysisResult.value = "Erreur de connexion à l'IA de vision.";
      print("Error analyzing image: $e");
    } finally {
      isAnalyzing.value = false;
    }
  }

  void reset() {
    selectedFile.value = null;
    analysisResult.value = '';
  }
}
