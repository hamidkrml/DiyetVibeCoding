import 'package:flutter_riverpod/flutter_riverpod.dart';

// Mock Data Models
class DailyStat {
  final String label;
  final String value;
  final String unit;
  final String
  iconPath; // Using material icons for now, but keeping structure generic
  final double progress; // 0.0 to 1.0

  DailyStat({
    required this.label,
    required this.value,
    required this.unit,
    required this.iconPath,
    required this.progress,
  });
}

class HomeState {
  final String selectedMood;
  final List<DailyStat> stats;

  HomeState({required this.selectedMood, required this.stats});

  HomeState copyWith({String? selectedMood, List<DailyStat>? stats}) {
    return HomeState(
      selectedMood: selectedMood ?? this.selectedMood,
      stats: stats ?? this.stats,
    );
  }
}

// ViewModel (Riverpod 2.0 Notifier)
class HomeViewModel extends Notifier<HomeState> {
  @override
  HomeState build() {
    return HomeState(
      selectedMood: 'Happy',
      stats: [
        DailyStat(
          label: 'Steps',
          value: '1400',
          unit: 'steps',
          iconPath: 'steps',
          progress: 0.6,
        ),
        DailyStat(
          label: 'Calories',
          value: '954',
          unit: 'kcal',
          iconPath: 'fire',
          progress: 0.75,
        ),
        DailyStat(
          label: 'Distance',
          value: '16.4',
          unit: 'km',
          iconPath: 'map',
          progress: 0.8,
        ),
        DailyStat(
          label: 'Heart Rate',
          value: '102',
          unit: 'bpm',
          iconPath: 'heart',
          progress: 0.5,
        ),
      ],
    );
  }

  void selectMood(String mood) {
    state = state.copyWith(selectedMood: mood);
  }
}

final homeViewModelProvider = NotifierProvider<HomeViewModel, HomeState>(
  HomeViewModel.new,
);
