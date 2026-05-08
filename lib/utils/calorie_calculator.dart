import '../models/user_profile.dart';

class CalorieCalculator {
  static double _activityFactor(String level) {
    switch (level) {
      case 'sedentary':
        return 1.2;
      case 'light':
        return 1.375;
      case 'moderate':
        return 1.55;
      case 'active':
        return 1.725;
      case 'very_active':
        return 1.9;
      default:
        return 1.55;
    }
  }

  static int _goalAdjustment(String goal) {
    switch (goal) {
      case 'lose':
        return -300;
      case 'gain':
        return 300;
      case 'maintain':
      default:
        return 0;
    }
  }

  static double calculateBmr(UserProfile profile) {
    final weight = profile.weightKg;
    final height = profile.heightCm;
    final age = profile.age.toDouble();

    if (profile.gender == 'female') {
      return (10 * weight) + (6.25 * height) - (5 * age) - 161;
    }
    return (10 * weight) + (6.25 * height) - (5 * age) + 5;
  }

  static int calculateTargetCalories(UserProfile profile) {
    final bmr = calculateBmr(profile);
    final tdee = bmr * _activityFactor(profile.activityLevel);
    final adjusted = tdee + _goalAdjustment(profile.goal);
    return adjusted.round().clamp(1200, 5000);
  }

  static String formatCalories(int calories) => '$calories kkal';
}
