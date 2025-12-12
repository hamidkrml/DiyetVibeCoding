import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../auth/presentation/viewmodels/user_viewmodel.dart';
import 'onboarding_page.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  // Form Data
  String _gender = 'Male';
  int _age = 25;
  int _height = 170;
  double _weight = 70;
  String _activityLevel = 'Moderate';
  String _goal = 'Maintain';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(), // Disable swipe
                onPageChanged: (page) => setState(() => _currentPage = page),
                children: [
                  // 1. Gender
                  OnboardingPage(
                    title: 'Your Gender?',
                    child: Column(
                      children: [
                        _buildOptionBtn(
                          'Male',
                          _gender == 'Male',
                          (v) => setState(() => _gender = v),
                        ),
                        const SizedBox(height: 16),
                        _buildOptionBtn(
                          'Female',
                          _gender == 'Female',
                          (v) => setState(() => _gender = v),
                        ),
                      ],
                    ),
                  ),
                  // 2. Age & Stats
                  OnboardingPage(
                    title: 'Your Stats?',
                    child: Column(
                      children: [
                        _buildInput(
                          'Age',
                          '$_age',
                          (v) => setState(() => _age = int.tryParse(v) ?? _age),
                        ),
                        const SizedBox(height: 16),
                        _buildInput(
                          'Height (cm)',
                          '$_height',
                          (v) => setState(
                            () => _height = int.tryParse(v) ?? _height,
                          ),
                        ),
                        const SizedBox(height: 16),
                        _buildInput(
                          'Weight (kg)',
                          '$_weight',
                          (v) => setState(
                            () => _weight = double.tryParse(v) ?? _weight,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // 3. Activity
                  OnboardingPage(
                    title: 'Activity Level?',
                    child: Column(
                      children: [
                        _buildOptionBtn(
                          'Sedentary',
                          _activityLevel == 'Sedentary',
                          (v) => setState(() => _activityLevel = v),
                        ),
                        const SizedBox(height: 16),
                        _buildOptionBtn(
                          'Moderate',
                          _activityLevel == 'Moderate',
                          (v) => setState(() => _activityLevel = v),
                        ),
                        const SizedBox(height: 16),
                        _buildOptionBtn(
                          'Active',
                          _activityLevel == 'Active',
                          (v) => setState(() => _activityLevel = v),
                        ),
                      ],
                    ),
                  ),
                  // 4. Goal
                  OnboardingPage(
                    title: 'Your Goal?',
                    child: Column(
                      children: [
                        _buildOptionBtn(
                          'Lose Weight',
                          _goal == 'Lose Weight',
                          (v) => setState(() => _goal = v),
                        ),
                        const SizedBox(height: 16),
                        _buildOptionBtn(
                          'Maintain',
                          _goal == 'Maintain',
                          (v) => setState(() => _goal = v),
                        ),
                        const SizedBox(height: 16),
                        _buildOptionBtn(
                          'Gain Weight',
                          _goal == 'Gain Weight',
                          (v) => setState(() => _goal = v),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (_currentPage > 0)
                    TextButton(
                      onPressed: () => _pageController.previousPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.ease,
                      ),
                      child: const Text('Back'),
                    )
                  else
                    const SizedBox(width: 48),

                  ElevatedButton(
                    onPressed: _nextPage,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: Text(
                      _currentPage == 3 ? 'Finish' : 'Next',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _nextPage() {
    if (_currentPage < 3) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.ease,
      );
    } else {
      // Calculate and Save
      ref
          .read(userViewModelProvider.notifier)
          .completeOnboarding(
            gender: _gender,
            age: _age,
            height: _height,
            weight: _weight,
            activityLevel: _activityLevel,
            goal: _goal,
          );
      context.go('/');
    }
  }

  Widget _buildOptionBtn(
    String label,
    bool isSelected,
    Function(String) onTap,
  ) {
    return GestureDetector(
      onTap: () => onTap(label),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.grey.shade300,
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: isSelected ? Colors.white : AppColors.textPrimary,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInput(
    String label,
    String initialVal,
    Function(String) onChanged,
  ) {
    return TextField(
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
      ),
      keyboardType: TextInputType.number,
      onChanged: onChanged,
      controller: TextEditingController(text: initialVal.toString())
        ..selection = TextSelection.fromPosition(
          TextPosition(offset: initialVal.length),
        ),
    );
  }
}
