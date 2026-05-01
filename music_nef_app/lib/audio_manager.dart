import 'dart:ffi';
import 'package:flutter/material.dart'; //valutnot için
import 'package:just_audio/just_audio.dart';
import 'package:music_nef_app/backend_islemleri/gemini_ile_konusma.dart';


class AudioManager {
  static final AudioManager _instance = AudioManager._internal();
  factory AudioManager() => _instance;
  AudioManager._internal();

  final AudioPlayer player = AudioPlayer();

  bool sarki_tiklandi = false;
  final GeminiService _gemini= GeminiService();
  String sarki_adi = "";
  String sanatci_adi = "";
  String chatbotMesaji = "";
  Future<void> play(
    String url, {
    required String sarki,
    required String sanatci,
  }) async {
    sarki_adi = sarki;
    sanatci_adi = sanatci;
    sarki_tiklandi = true;

    await player.setUrl(url);
    player.play();
    chatbotMesaji =
        await _gemini.explainSong(sarkiAdi: sarki, sanatciAdi: sanatci) ??
        "AI cevap veremedi";
  }

  void durdur() {
    player.pause();
  }

  Stream<bool> get play_streamim => player.playingStream;
}
