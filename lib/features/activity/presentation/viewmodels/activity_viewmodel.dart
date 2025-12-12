import 'package:flutter_riverpod/flutter_riverpod.dart';

class ActivityState {
  final int totalCalories;
  final int protein;
  final int proteinTarget;
  final int fat;
  final int fatTarget;
  final int carbs;
  final int carbsTarget;
  // Mock chart data - simple list of doubles for now
  final List<double> calorieTrend;

  ActivityState({
    required this.totalCalories,
    required this.protein,
    required this.proteinTarget,
    required this.fat,
    required this.fatTarget,
    required this.carbs,
    required this.carbsTarget,
    required this.calorieTrend,
  });
}

class ActivityViewModel extends Notifier<ActivityState> {
  @override
  ActivityState build() {
    return ActivityState(
      totalCalories: 2100,
      protein: 120,
      proteinTarget: 150,
      fat: 65,
      fatTarget: 80,
      carbs: 210,
      carbsTarget: 300,
      calorieTrend: [
        1800,
        2100,
        1950,
        2200,
        2400,
        2100,
        2300,
      ], // Mock daily values
    );
  }
}

final activityViewModelProvider =
    NotifierProvider<ActivityViewModel, ActivityState>(ActivityViewModel.new);
