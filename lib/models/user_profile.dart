class UserProfile {
  final int? id;
  final String name;
  final int age;
  final double heightCm;
  final double weightKg;
  final String gender; // male | female
  final String activityLevel; // sedentary | light | moderate | active | very_active
  final String goal; // lose | maintain | gain
  final int targetCalories;

  const UserProfile({
    this.id,
    required this.name,
    required this.age,
    required this.heightCm,
    required this.weightKg,
    required this.gender,
    required this.activityLevel,
    required this.goal,
    required this.targetCalories,
  });

  UserProfile copyWith({
    int? id,
    String? name,
    int? age,
    double? heightCm,
    double? weightKg,
    String? gender,
    String? activityLevel,
    String? goal,
    int? targetCalories,
  }) {
    return UserProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      age: age ?? this.age,
      heightCm: heightCm ?? this.heightCm,
      weightKg: weightKg ?? this.weightKg,
      gender: gender ?? this.gender,
      activityLevel: activityLevel ?? this.activityLevel,
      goal: goal ?? this.goal,
      targetCalories: targetCalories ?? this.targetCalories,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id ?? 1,
      'name': name,
      'age': age,
      'height_cm': heightCm,
      'weight_kg': weightKg,
      'gender': gender,
      'activity_level': activityLevel,
      'goal': goal,
      'target_calories': targetCalories,
    };
  }

  factory UserProfile.fromMap(Map<String, dynamic> map) {
    return UserProfile(
      id: map['id'] as int?,
      name: (map['name'] ?? '') as String,
      age: (map['age'] as num).toInt(),
      heightCm: (map['height_cm'] as num).toDouble(),
      weightKg: (map['weight_kg'] as num).toDouble(),
      gender: (map['gender'] ?? 'male') as String,
      activityLevel: (map['activity_level'] ?? 'moderate') as String,
      goal: (map['goal'] ?? 'maintain') as String,
      targetCalories: (map['target_calories'] as num).toInt(),
    );
  }
}
