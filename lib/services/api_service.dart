import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:radio_flutter/models/modleleRadio.dart';

class ApiService {
  static const String baseUrl = "https://de1.api.radio-browser.info/json/stations";

  /// Récupère les stations radio de l'API
  static Future<List<RadioModel>> fetchRadios({
    int limit = 50,
    bool hidebroken = true,
    String order = 'votes',
    bool reverse = true,
  }) async {
    try {
      print("🔵 [ApiService] Chargement des radios...");

      final Uri uri = Uri.parse(baseUrl).replace(
        queryParameters: {
          'limit': limit.toString(),
          'hidebroken': hidebroken.toString(),
          'order': order,
          'reverse': reverse.toString(),
        },
      );

      final response = await http.get(uri).timeout(
        const Duration(seconds: 15),
        onTimeout: () {
          throw Exception("Timeout - Aucune réponse du serveur");
        },
      );

      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);

        // ✅ Filtrer les stations avec URL valide
        List<RadioModel> radios = data
            .where((e) =>
                e['url'] != null &&
                e['url'].toString().isNotEmpty &&
                e['name'] != null &&
                e['name'].toString().isNotEmpty)
            .map((e) => RadioModel.fromJson(e))
            .toList();

        print("✅ [ApiService] ${radios.length} stations chargées avec succès");
        return radios;
      } else {
        throw Exception(
          "❌ Erreur API: ${response.statusCode}",
        );
      }
    } on http.ClientException catch (e) {
      print("❌ [ApiService] Erreur réseau: $e");
      rethrow;
    } catch (e) {
      print("❌ [ApiService] Erreur: $e");
      rethrow;
    }
  }

  /// Valide une URL de station
  static bool isValidUrl(String url) {
    return url.startsWith('http://') || url.startsWith('https://');
  }

  /// Teste une URL avant de lire
  static Future<bool> testRadioUrl(String url) async {
    try {
      final response = await http.head(Uri.parse(url)).timeout(
        const Duration(seconds: 5),
      );
      return response.statusCode == 200;
    } catch (e) {
      print("⚠️ [ApiService] URL invalide: $url");
      return false;
    }
  }
}