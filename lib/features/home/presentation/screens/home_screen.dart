import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../auth/presentation/viewmodels/user_viewmodel.dart';
import '../viewmodels/home_viewmodel.dart';
import '../widgets/mood_tracker.dart';
import '../widgets/stats_card.dart';
import '../../../../core/widgets/animation_wrapper.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final homeState = ref.watch(homeViewModelProvider);
    final userState = ref.watch(userViewModelProvider);
    final viewModel = ref.read(homeViewModelProvider.notifier);
    final userViewModel = ref.read(userViewModelProvider.notifier);

    // Redirection Logic
    if (userState.isFirstLaunch) {
      Future.microtask(() => context.go('/onboarding'));
    }

    final remainingCalories =
        userState.targetCalories - userState.eatenCalories;
    final progress = (userState.targetCalories > 0)
        ? (userState.eatenCalories / userState.targetCalories).clamp(0.0, 1.0)
        : 0.0;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Günaydın,',
                        style: Theme.of(
                          context,
                        ).textTheme.bodyLarge?.copyWith(color: Colors.grey),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Değerli Üye',
                        style: Theme.of(context).textTheme.headlineMedium
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const CircleAvatar(
                    radius: 24,
                    backgroundImage: NetworkImage(
                      'https://i.pravatar.cc/150?img=12',
                    ),
                    backgroundColor: Colors.grey,
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // Calorie Ring (Dynamic)
              Center(
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 200,
                      height: 200,
                      child: CircularProgressIndicator(
                        value: progress,
                        strokeWidth: 15,
                        backgroundColor: Colors.grey.shade200,
                        color: AppColors.calorie,
                        strokeCap: StrokeCap.round,
                      ),
                    ),
                    Column(
                      children: [
                        Text(
                          '$remainingCalories',
                          style: Theme.of(context).textTheme.displaySmall
                              ?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppColors.textPrimary,
                              ),
                        ),
                        Text(
                          'Kalan Kalori',
                          style: Theme.of(
                            context,
                          ).textTheme.bodyMedium?.copyWith(color: Colors.grey),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildAddFoodBtn(
                    'Kahvaltı (+300)',
                    () => userViewModel.addFoodCalories(300),
                  ),
                  const SizedBox(width: 16),
                  _buildAddFoodBtn(
                    'Öğle (+500)',
                    () => userViewModel.addFoodCalories(500),
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // Mood Tracker
              Text(
                'Bugün nasıl hissediyorsun?',
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 16),
              MoodTracker(
                selectedMood: homeState.selectedMood,
                onMoodSelected: viewModel.selectMood,
              ),

              const SizedBox(height: 32),

              // Stats Grid
              Text(
                'Günlük İstatistikler',
                style: Theme.of(
                  context,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.85,
                ),
                itemCount: homeState.stats.length,
                itemBuilder: (context, index) {
                  final stat = homeState.stats[index];
                  // Localize Stat Labels
                  String label = stat.label;
                  if (label == 'Steps') label = 'Adım';
                  if (label == 'Calories') label = 'Kalori';
                  if (label == 'Distance') label = 'Mesafe';
                  if (label == 'Heart Rate') label = 'Nabız';

                  return AnimationWrapper(
                    index: index,
                    child: StatsCard(
                      label: label,
                      value: stat.value,
                      unit: stat.unit,
                      icon: _getIconForStat(stat.label),
                      iconColor: _getColorForStat(stat.label),
                      progress: stat.progress,
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAddFoodBtn(String label, VoidCallback onTap) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryLight.withValues(
          alpha: 0.2,
        ), // Updated to withValues
        elevation: 0,
        foregroundColor: AppColors.primary,
      ),
      child: Text(label),
    );
  }

  IconData _getIconForStat(String label) {
    switch (label) {
      case 'Steps':
        return Icons.directions_walk;
      case 'Calories':
        return Icons.local_fire_department;
      case 'Distance':
        return Icons.map;
      case 'Heart Rate':
        return Icons.favorite;
      default:
        return Icons.circle;
    }
  }

  Color _getColorForStat(String label) {
    switch (label) {
      case 'Steps':
        return AppColors.primary;
      case 'Calories':
        return AppColors.calorie;
      case 'Distance':
        return AppColors.protein;
      case 'Heart Rate':
        return AppColors.fat;
      default:
        return AppColors.primary;
    }
  }
}
