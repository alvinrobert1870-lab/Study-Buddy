import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:serverpod/serverpod.dart';

class StudyEndpoint extends Endpoint {
  Future<String> ask(Session session, String question) async {
    final apiKey = session.serverpod.getPassword('geminiKey');
    if (apiKey == null) {
      throw Exception('geminiKey is missing from config/passwords.yaml');
    }

    final response = await http.post(
      Uri.parse(
        'https://generativelanguage.googleapis.com/v1beta/models/gemini-3.5-flash-lite:generateContent',
      ),
      headers: {
        'x-goog-api-key': apiKey,
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'systemInstruction': {
          'parts': [
            {
              'text':
                  'You are Study Buddy. Give clear, well-structured answers.',
            },
          ],
        },
        'contents': [
          {
            'parts': [
              {'text': question},
            ],
          },
        ],
      }),
    );

    if (response.statusCode != 200) {
      throw Exception(
        'AI request failed: ${response.statusCode} ${response.body}',
      );
    }

    final data = jsonDecode(response.body);
    return data['candidates'][0]['content']['parts'][0]['text'] as String;
  }
}
