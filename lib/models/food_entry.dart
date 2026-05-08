import 'food_item.dart';

enum EntrySource { manual, ai }

class FoodEntry {
  final int? id;
  final EntrySource source;
  final String title;
  final String note;
  final int totalCalories;
  final DateTime createdAt;
  final List<FoodItem> items;

  const FoodEntry({
    this.id,
    required this.source,
    required this.title,
    required this.note,
    required this.totalCalories,
    required this.createdAt,
    required this.items,
  });

  String get sourceLabel => source == EntrySource.manual ? 'Manual' : 'AI';
  String get dateKey => createdAt.toIso8601String().substring(0, 10);

  String get shortItemsText {
    if (items.isEmpty) return '-';
    return items.map((e) => '${e.name} x${e.quantity}').join(', ');
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'source': source.name,
      'title': title,
      'note': note,
      'total_calories': totalCalories,
      'created_at': createdAt.toIso8601String(),
      'items_json': FoodItem.encodeList(items),
    };
  }

  factory FoodEntry.fromMap(Map<String, dynamic> map) {
    return FoodEntry(
      id: map['id'] as int?,
      source: (map['source'] as String? ?? 'manual') == 'ai'
          ? EntrySource.ai
          : EntrySource.manual,
      title: (map['title'] ?? '') as String,
      note: (map['note'] ?? '') as String,
      totalCalories: (map['total_calories'] as num).toInt(),
      createdAt: DateTime.parse(map['created_at'] as String),
      items: FoodItem.decodeList(map['items_json'] as String),
    );
  }
}
