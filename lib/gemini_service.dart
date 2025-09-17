import 'package:google_generative_ai/google_generative_ai.dart';

class GeminiService  {
  final GenerativeModel _model;

  GeminiService(String apiKey)
     : _model = GenerativeModel(model: 'gemini-1.5-flash', apiKey: apiKey);

  Future<String> generateText(String prompt) async {
    final content = [Content.text(prompt)];
    final response = await _model.generateContent(content);

    return response.text ?? "No Response from Gemini";
  }
}