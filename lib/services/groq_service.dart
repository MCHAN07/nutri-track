import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/food_item.dart';
import '../models/user_profile.dart';
import '../utils/indonesian_foods.dart';

class GroqMealResult {
  final String title;
  final String note;
  final List<FoodItem> items;

  const GroqMealResult({
    required this.title,
    required this.note,
    required this.items,
  });

  int get totalCalories => items.fold<int>(0, (sum, item) => sum + item.totalCalories);
}

class GroqService {
  GroqService({
    String? apiKey,
    this.model = 'llama-3.1-8b-instant',
  }) : apiKey = apiKey ?? _dummyKey;

  static const _dummyKey = 'GROQ_API_KEY_DUMMY';

  final String apiKey;
  final String model;

  Future<GroqMealResult> parseMealText(
    String userText, {
    UserProfile? profile,
  }) async {
    if (apiKey == _dummyKey || apiKey.trim().isEmpty) {
      return _fallbackParse(userText);
    }

    try {
      final prompt = _buildPrompt(userText, profile);
      final response = await http.post(
        Uri.parse('https://api.groq.com/openai/v1/chat/completions'),
        headers: {
          'Authorization': 'Bearer $apiKey',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'model': model,
          'temperature': 0.2,
          'messages': [
            {
              'role': 'system',
              'content': 'You are a nutrition parser. Return only valid JSON. No markdown.',
            },
            {'role': 'user', 'content': prompt},
          ],
        }),
      );

      if (response.statusCode < 200 || response.statusCode >= 300) {
        return _fallbackParse(userText);
      }

      final body = jsonDecode(response.body) as Map<String, dynamic>;
      final content = body['choices']?[0]?['message']?['content']?.toString().trim() ?? '';
      final jsonText = _extractJson(content);
      final parsed = jsonDecode(jsonText) as Map<String, dynamic>;

      return _resultFromParsed(parsed, userText);
    } catch (_) {
      return _fallbackParse(userText);
    }
  }

  String _buildPrompt(String text, UserProfile? profile) {
    final profileNote = profile == null
        ? 'Tidak ada profile.'
        : 'Profile: umur ${profile.age}, ${profile.heightCm} cm, ${profile.weightKg} kg, gender ${profile.gender}, aktivitas ${profile.activityLevel}, target ${profile.targetCalories} kkal.';

    return '''
Parsing makanan dari teks bahasa Indonesia.

$profileNote

Teks user:
$text

Keluarkan JSON murni dengan format:
{
  "title": "Nama ringkas meal",
  "note": "catatan singkat",
  "items": [
    {
      "name": "Nasi putih",
      "unit": "entong",
      "quantity": 3,
      "caloriesPerUnit": 130
    }
  ]
}

Aturan:
- Pahami bahasa santai Indonesia.
- Pecah makanan ke item terpisah.
- Isi quantity sebagai angka bulat.
- Jika kalori tidak pasti, gunakan estimasi umum.
- Total kalori dihitung dari quantity x caloriesPerUnit.
- Jangan tambahkan teks lain selain JSON.
''';
  }

  String _extractJson(String content) {
    final start = content.indexOf('{');
    final end = content.lastIndexOf('}');
    if (start >= 0 && end > start) {
      return content.substring(start, end + 1);
    }
    return content;
  }

  GroqMealResult _resultFromParsed(Map<String, dynamic> parsed, String fallbackTitle) {
    final title = (parsed['title']?.toString().trim().isNotEmpty ?? false)
        ? parsed['title'].toString().trim()
        : fallbackTitle;
    final note = parsed['note']?.toString() ?? '';
    final rawItems = (parsed['items'] as List<dynamic>? ?? []);

    final items = rawItems.map((e) {
      final map = Map<String, dynamic>.from(e as Map);
      return FoodItem(
        name: map['name']?.toString() ?? 'Item',
        unit: map['unit']?.toString() ?? 'porsi',
        caloriesPerUnit: (map['caloriesPerUnit'] as num?)?.toInt() ?? 0,
        quantity: (map['quantity'] as num?)?.toInt() ?? 1,
      );
    }).toList();

    if (items.isEmpty) {
      return _fallbackParse(fallbackTitle);
    }

    return GroqMealResult(title: title, note: note, items: items);
  }

  GroqMealResult _fallbackParse(String text) {
    final normalized = text.toLowerCase();
    final matches = <FoodItem>[];
    final seenNames = <String>{};

    final uniqueNames = IndonesianFoods.catalog.map((e) => e.name).toSet();

    for (final name in uniqueNames) {
      if (!normalized.contains(name.toLowerCase())) continue;

      final candidates = IndonesianFoods.catalog.where((e) => e.name == name).toList();
      FoodItem chosen = candidates.first;

      final unitMatch = candidates.where((e) => normalized.contains(e.unit.toLowerCase())).toList();
      if (unitMatch.isNotEmpty) {
        chosen = unitMatch.first;
      }

      final qty = _extractQuantity(normalized, name.toLowerCase()) ?? 1;
      final key = '${chosen.name}|${chosen.unit}';
      if (seenNames.add(key)) {
        matches.add(chosen.copyWith(quantity: qty));
      }
    }

    if (matches.isEmpty) {
      return GroqMealResult(
        title: 'AI Intake',
        note: 'Tidak bisa memecah teks secara otomatis. Simpan sebagai catatan manual.',
        items: [
          FoodItem(
            name: text.trim().isEmpty ? 'Catatan makanan' : text.trim(),
            unit: 'porsi',
            caloriesPerUnit: 0,
            quantity: 1,
            isCustom: true,
          ),
        ],
      );
    }

    return GroqMealResult(
      title: 'AI Intake',
      note: 'Hasil diproses dengan fallback lokal.',
      items: matches,
    );
  }

  int? _extractQuantity(String text, String key) {
    final idx = text.indexOf(key);
    if (idx < 0) return null;

    final before = text.substring(0, idx);
    final patterns = [
      RegExp(r'(\d+)\s*(?:x|kali|porsi|piring|entong|centong|cup|buah|butir|tusuk|gelas|lembar|potong|mangkuk)\s*$'),
      RegExp(r'(\d+)\s*$'),
    ];

    for (final pattern in patterns) {
      final match = pattern.firstMatch(before);
      if (match != null) {
        return int.tryParse(match.group(1) ?? '');
      }
    }

    return null;
  }
}
