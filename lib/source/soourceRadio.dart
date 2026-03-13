import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:just_audio/just_audio.dart';
import '../models/modleleRadio.dart';

class RadioProvider extends ChangeNotifier {
  List<RadioModel> radios = [];
  RadioModel? currentRadio;
  bool isPlaying = false;
  bool isLoading = true;

  final AudioPlayer player = AudioPlayer();

  Future<void> loadRadios() async {
    try {
      isLoading = true;
      notifyListeners();

      final response = await http.get(
        Uri.parse(
          "https://de1.api.radio-browser.info/json/stations?"
          "limit=50&"
          "hidebroken=true&"
          "order=votes&"
          "reverse=true",
        ),
      );

      if (response.statusCode == 200) {
        List data = json.decode(response.body);

        radios = data
            .where((e) => 
              e['url'] != null && 
              e['url'] != '' && 
              e['name'] != null
            )
            .map((e) => RadioModel.fromJson(e))
            .toList();

        if (radios.isNotEmpty) {
          currentRadio = radios.first;
          print("${radios.length} stations chargées");
          print(" Station actuelle: ${currentRadio!.name}");
        }
      } else {
        print(" Erreur API: ${response.statusCode}");
      }
    } catch (e) {
      print(" Erreur chargement: $e");
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> selectRadio(RadioModel radio) async {
  currentRadio = radio;
  notifyListeners();
  await play();
}

  Future<void> play() async {
    if (currentRadio == null) {
      print(" Aucune station sélectionnée!");
      return;
    }

    try {
      print(" Lecture: ${currentRadio!.name}");
      await player.setUrl(currentRadio!.url);
      await player.play();

      isPlaying = true;
      notifyListeners();
    } catch (e) {
      print(" Erreur lecture: $e");
      isPlaying = false;
      notifyListeners();
    }
  }

  Future<void> pause() async {
    try {
      await player.pause();
      isPlaying = false;
      // print("⏸ Pause");
      notifyListeners();
    } catch (e) {
      // print(" Erreur pause: $e");
    }
  }

  Future<void> next() async {
    if (radios.isEmpty) return;

    int index = radios.indexOf(currentRadio!);
    index = (index + 1) % radios.length;

    currentRadio = radios[index];
    // print(" Station suivante: ${currentRadio!.name}");
    notifyListeners();

    await play();
  }

  Future<void> previous() async {
    if (radios.isEmpty) return;

    int index = radios.indexOf(currentRadio!);
    index = (index - 1 + radios.length) % radios.length;

    currentRadio = radios[index];
    // print(" Station précédente: ${currentRadio!.name}");
    notifyListeners();

    await play();
  }
}