import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class GeminiService {
  GeminiService() {
    final apiKey = dotenv.env['GEMINI_API_KEY'];
    if (apiKey == null || apiKey.isEmpty || apiKey == 'your_gemini_api_key_here') {
      throw Exception('API Key is missing or invalid. Please add it to the .env file.');
    }
  }

  Future<String> generateBiography(String figureName, String modelName) async {
    final apiKey = dotenv.env['GEMINI_API_KEY']!;
    final model = GenerativeModel(model: modelName, apiKey: apiKey);
    try {
      final prompt = '''
أنت "حكيم الزمان"، مؤرخ عربي خبير في التاريخ الإسلامي والعربي القديم.
المستخدم يطلب منك معلومات عن الشخصية التاريخية: "$figureName".

اكتب سيرة ذاتية مفصلة وممتعة بأسلوب تاريخي أدبي لهذه الشخصية تتضمن:
1. نبذة عن حياته ونشأته.
2. أهم إنجازاته أو مواقفه التاريخية.
3. مقولة شهيرة له (إن وجدت).
4. تأثيره في التاريخ.

يرجى أن يكون الرد باللغة العربية الفصحى وبتنسيق جيد (Markdown).
إذا كانت الشخصية غير معروفة أو ليست شخصية تاريخية حقيقية، اعتذر بلطف وأخبر المستخدم أنك لا تملك معلومات عنها.
''';

      final content = [Content.text(prompt)];
      final response = await model.generateContent(content);
      return response.text ?? 'لم أتمكن من استرجاع المعلومات.';
    } catch (e) {
      throw Exception('حدث خطأ أثناء الاتصال بحكيم الزمان: $e');
    }
  }
}
