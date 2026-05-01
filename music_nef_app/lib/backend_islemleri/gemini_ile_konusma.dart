import 'package:google_generative_ai/google_generative_ai.dart';

class GeminiService {
  static const String _apiKey = "BURAYA_KENDI_API_ANAHTARINIZI_YAZIN_ve_kimseyle_PAYLAŞMAYIN";

  late final GenerativeModel _model;

  GeminiService() {
    _model = GenerativeModel(model: 'gemini-2.5-flash', apiKey: _apiKey);
  }

  Future<String?> sendMessage(String message) async {
    try {
      final response = await _model.generateContent([Content.text(message)]);
      return response.text;
    } catch (e) {
      return "$e";
    }
  }
  Future<String?> explainSong({
    required String sarkiAdi,
    required String sanatciAdi,
  }) async {
    final prompt =
        '''
You are a creative writer and a literature teacher.

Write a short story inspired by the song "$sarkiAdi" by "$sanatciAdi".
Do NOT summarize the song.
Do NOT quote the lyrics.

Create a story that reflects the emotions and themes of the song.

After the story:
1. Say which type of BOOK, FILM, or TV SERIES this story could belong to.
2. Briefly explain the emotional theme in simple language,
   as if explaining to a student.

Rules:
- First write in ENGLISH
- Then write the same story in TURKISH
- Maximum 2 short paragraphs per language
- Emotional but simple language

''';

    return await sendMessage(prompt);
  }
}
