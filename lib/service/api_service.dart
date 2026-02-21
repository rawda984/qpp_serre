import 'dart:convert';
import 'dart:typed_data';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl =
      "http://127.0.0.1:5000"; // Update with your server IP

  // 1. Control Prediction
  static Future<Map<String, dynamic>> predictControl({
    required double tempSerre,
    required double tempExt,
    required double humidite,
    required double niveauEau,
    required int phase,
    required int variete,
  }) async {
    final response = await http.post(
      Uri.parse("$baseUrl/ai/control"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "temp_serre": tempSerre,
        "temp_ext": tempExt,
        "humidite": humidite,
        "niveau_eau": niveauEau,
        "phase": phase,
        "variete": variete,
      }),
    );
    return jsonDecode(response.body);
  }

  // 2. Yield Prediction
  static Future<Map<String, dynamic>> predictYield({
    required int nbPlants,
    required int varieteCode,
  }) async {
    final response = await http.post(
      Uri.parse("$baseUrl/ai/yield"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"nb_plants": nbPlants, "variete_code": varieteCode}),
    );
    print(response.body);
    return jsonDecode(response.body);
  }

  // 3. Disease Detection (Multipart - Bytes based)
  static Future<Map<String, dynamic>> detectDisease({
    required String fileName,
    required Uint8List bytes,
  }) async {
    var request = http.MultipartRequest(
      'POST',
      Uri.parse("$baseUrl/ai/detect-disease"),
    );

    request.files.add(
      http.MultipartFile.fromBytes('file', bytes, filename: fileName),
    );

    var streamedResponse = await request.send();
    var response = await http.Response.fromStream(streamedResponse);
    return jsonDecode(response.body);
  }

  // 4. Chatbot
  static Future<Map<String, dynamic>> askQuestion(String question) async {
    final response = await http.post(
      Uri.parse("$baseUrl/ai/ask"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"question": question}),
    );
    print("response");
    print(response.body);
    return jsonDecode(response.body);
  }
}
