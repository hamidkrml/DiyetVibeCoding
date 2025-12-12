import 'package:flutter_riverpod/flutter_riverpod.dart';

class WeightState {
  final double currentWeight;
  final double targetWeight;
  final List<double> history; // Mock history

  WeightState({
    required this.currentWeight,
    required this.targetWeight,
    required this.history,
  });

  WeightState copyWith({
    double? currentWeight,
    double? targetWeight,
    List<double>? history,
  }) {
    return WeightState(
      currentWeight: currentWeight ?? this.currentWeight,
      targetWeight: targetWeight ?? this.targetWeight,
      history: history ?? this.history,
    );
  }
}

class WeightViewModel extends Notifier<WeightState> {
  @override
  WeightState build() {
    return WeightState(
      currentWeight: 75.0,
      targetWeight: 70.0,
      history: [76.5, 76.0, 75.8, 75.2, 75.0],
    );
  }

  void updateWeight(double weight) {
    state = state.copyWith(currentWeight: weight);
  }
}

final weightViewModelProvider = NotifierProvider<WeightViewModel, WeightState>(
  WeightViewModel.new,
);
