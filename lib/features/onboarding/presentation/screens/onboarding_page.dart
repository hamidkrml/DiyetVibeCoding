import 'package:flutter/material.dart';

class OnboardingPage extends StatelessWidget {
  final String title;
  final Widget child;

  const OnboardingPage({super.key, required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: Theme.of(
              context,
            ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 48),
          child,
        ],
      ),
    );
  }
}
