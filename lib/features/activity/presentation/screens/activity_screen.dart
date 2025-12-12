import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_colors.dart';
import '../viewmodels/activity_viewmodel.dart';
import '../widgets/macro_progress_bar.dart';
import '../widgets/overall_calorie_chart.dart';

class ActivityScreen extends ConsumerWidget {
  const ActivityScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activityState = ref.watch(activityViewModelProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Aktiviteler'),
        centerTitle: true,
        actions: [
          IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Date Selector Mock
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(7, (index) {
                  final isSelected = index == 3;
                  return Container(
                    margin: const EdgeInsets.only(right: 12),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.primary : Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: AppColors.primary.withValues(alpha: 0.4),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ]
                          : [],
                    ),
                    child: Column(
                      children: [
                        Text(
                          [
                            'Pzt',
                            'Sal',
                            'Çar',
                            'Per',
                            'Cum',
                            'Cmt',
                            'Paz',
                          ][index],
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.grey,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          (12 + index).toString(),
                          style: TextStyle(
                            color: isSelected
                                ? Colors.white
                                : AppColors.textPrimary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ),
            ),

            const SizedBox(height: 32),

            // Chart
            OverallCalorieChart(data: activityState.calorieTrend),

            const SizedBox(height: 32),

            // Macros
            Text(
              'Bugünün Öğünleri',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.03),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  MacroProgressBar(
                    label: 'Kalori',
                    value: activityState.totalCalories,
                    target: 2500,
                    color: AppColors.calorie,
                  ),
                  MacroProgressBar(
                    label: 'Protein',
                    value: activityState.protein,
                    target: activityState.proteinTarget,
                    color: AppColors.protein,
                  ),
                  MacroProgressBar(
                    label: 'Karbonhidrat',
                    value: activityState.carbs,
                    target: activityState.carbsTarget,
                    color: AppColors.carbs,
                  ),
                  MacroProgressBar(
                    label: 'Yağ',
                    value: activityState.fat,
                    target: activityState.fatTarget,
                    color: AppColors.fat,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
