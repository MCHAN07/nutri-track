import 'dart:convert';

class FoodItem {
  final String name;
  final String unit;
  final int caloriesPerUnit;
  final int quantity;
  final bool isCustom;

  const FoodItem({
    required this.name,
    required this.unit,
    required this.caloriesPerUnit,
    this.quantity = 1,
    this.isCustom = false,
  });

  int get totalCalories => caloriesPerUnit * quantity;

  String get displayName => '$name • $unit';

  FoodItem copyWith({
    String? name,
    String? unit,
    int? caloriesPerUnit,
    int? quantity,
    bool? isCustom,
  }) {
    return FoodItem(
      name: name ?? this.name,
      unit: unit ?? this.unit,
      caloriesPerUnit: caloriesPerUnit ?? this.caloriesPerUnit,
      quantity: quantity ?? this.quantity,
      isCustom: isCustom ?? this.isCustom,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'unit': unit,
      'calories_per_unit': caloriesPerUnit,
      'quantity': quantity,
      'is_custom': isCustom ? 1 : 0,
    };
  }

  factory FoodItem.fromMap(Map<String, dynamic> map) {
    return FoodItem(
      name: (map['name'] ?? '') as String,
      unit: (map['unit'] ?? '') as String,
      caloriesPerUnit: (map['calories_per_unit'] as num).toInt(),
      quantity: (map['quantity'] as num?)?.toInt() ?? 1,
      isCustom: (map['is_custom'] as int?) == 1,
    );
  }

  static String encodeList(List<FoodItem> items) {
    return jsonEncode(items.map((e) => e.toMap()).toList());
  }

  static List<FoodItem> decodeList(String source) {
    final decoded = jsonDecode(source) as List<dynamic>;
    return decoded
        .map((e) => FoodItem.fromMap(Map<String, dynamic>.from(e as Map)))
        .toList();
  }
}
