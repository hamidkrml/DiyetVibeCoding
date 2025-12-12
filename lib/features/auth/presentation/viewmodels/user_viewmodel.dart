import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/services/storage_service.dart';

class UserState {
  final bool isFirstLaunch;
  final String gender;
  final int age;
  final int height;
  final double weight;
  final String activityLevel;
  final String goal;
  final int targetCalories;
  final int eatenCalories;

  UserState({
    required this.isFirstLaunch,
    required this.gender,
    required this.age,
    required this.height,
    required this.weight,
    required this.activityLevel,
    required this.goal,
    required this.targetCalories,
    required this.eatenCalories,
  });

  UserState copyWith({
    bool? isFirstLaunch,
    String? gender,
    int? age,
    int? height,
    double? weight,
    String? activityLevel,
    String? goal,
    int? targetCalories,
    int? eatenCalories,
  }) {
    return UserState(
      isFirstLaunch: isFirstLaunch ?? this.isFirstLaunch,
      gender: gender ?? this.gender,
      age: age ?? this.age,
      height: height ?? this.height,
      weight: weight ?? this.weight,
      activityLevel: activityLevel ?? this.activityLevel,
      goal: goal ?? this.goal,
      targetCalories: targetCalories ?? this.targetCalories,
      eatenCalories: eatenCalories ?? this.eatenCalories,
    );
  }
}

class UserViewModel extends Notifier<UserState> {
  final StorageService _storageService = StorageService();

  @override
  UserState build() {
    // Initial load will be async, so we might need a Loading state or simple default
    _loadUser();
    return UserState(
      isFirstLaunch: true,
      gender: 'Male',
      age: 25,
      height: 170,
      weight: 70,
      activityLevel: 'Moderate',
      goal: 'Maintain',
      targetCalories: 2000,
      eatenCalories: 0,
    );
  }

  Future<void> _loadUser() async {
    final isFirst = await _storageService.isFirstLaunch();
    final data = await _storageService.getUserDetails();

    if (data != null) {
      state = state.copyWith(
        isFirstLaunch: isFirst,
        gender: data['gender'],
        age: data['age'],
        height: data['height'],
        weight: data['weight'],
        activityLevel: data['activityLevel'],
        goal: data['goal'],
        targetCalories: data['targetCalories'],
      );
    } else {
      state = state.copyWith(isFirstLaunch: isFirst);
    }
  }

  Future<void> completeOnboarding({
    required String gender,
    required int age,
    required int height,
    required double weight,
    required String activityLevel,
    required String goal,
  }) async {
    // Mifflin-St Jeor Formula
    double bmr;
    if (gender == 'Male') {
      bmr = (10 * weight) + (6.25 * height) - (5 * age) + 5;
    } else {
      bmr = (10 * weight) + (6.25 * height) - (5 * age) - 161;
    }

    // Activity Multiplier
    double activityMultiplier;
    switch (activityLevel) {
      case 'Sedentary':
        activityMultiplier = 1.2;
        break;
      case 'Active':
        activityMultiplier = 1.55;
        break;
      case 'Moderate':
      default:
        activityMultiplier = 1.375;
        break;
    }

    int target = (bmr * activityMultiplier).round();

    // Goal Adjustment
    if (goal == 'Lose Weight') target -= 500;
    if (goal == 'Gain Weight') target += 500;

    final userData = {
      'gender': gender,
      'age': age,
      'height': height,
      'weight': weight,
      'activityLevel': activityLevel,
      'goal': goal,
      'targetCalories': target,
    };

    await _storageService.saveUserDetails(userData);
    await _storageService.setFirstLaunchComplete();

    state = state.copyWith(
      isFirstLaunch: false,
      gender: gender,
      age: age,
      height: height,
      weight: weight,
      activityLevel: activityLevel,
      goal: goal,
      targetCalories: target,
    );
  }

  void addFoodCalories(int calories) {
    state = state.copyWith(eatenCalories: state.eatenCalories + calories);
  }
}

final userViewModelProvider = NotifierProvider<UserViewModel, UserState>(
  UserViewModel.new,
);
