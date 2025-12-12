import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class WeightSlider extends StatefulWidget {
  final double initialWeight;
  final Function(double) onWeightChanged;

  const WeightSlider({
    super.key,
    required this.initialWeight,
    required this.onWeightChanged,
  });

  @override
  State<WeightSlider> createState() => _WeightSliderState();
}

class _WeightSliderState extends State<WeightSlider> {
  late ScrollController _scrollController;
  final int _minWeight = 30; // kg
  final int _maxWeight = 150; // kg
  final double _itemWidth = 10.0; // Width between ticks

  @override
  void initState() {
    super.initState();
    final initialOffset = (widget.initialWeight - _minWeight) * 10 * _itemWidth;
    _scrollController = ScrollController(initialScrollOffset: initialOffset);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final centerPadding = screenWidth / 2;

    return SizedBox(
      height: 150,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // The Indicator
          const Positioned(
            top: 0,
            bottom: 40,
            child: Icon(
              Icons.arrow_drop_down,
              size: 40,
              color: AppColors.primary,
            ),
          ),

          // The Value Display
          Positioned(
            bottom: 0,
            child: Text(
              _getCurrentValue().toStringAsFixed(1),
              style: Theme.of(context).textTheme.displayMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
          ),

          // The Ruler
          NotificationListener<ScrollNotification>(
            onNotification: (notification) {
              if (notification is ScrollUpdateNotification) {
                _calculateValue();
              }
              return true;
            },
            child: ListView.builder(
              controller: _scrollController,
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemCount: (_maxWeight - _minWeight) * 10 + 1, // 0.1 increments
              padding: EdgeInsets.symmetric(horizontal: centerPadding),
              itemBuilder: (context, index) {
                final isMajor = index % 10 == 0;
                final isMedium = index % 5 == 0;

                return Container(
                  width: _itemWidth,
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    height: isMajor ? 60 : (isMedium ? 40 : 25),
                    width: isMajor ? 3 : 2,
                    color: isMajor
                        ? AppColors.textPrimary
                        : Colors.grey.shade300,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  double _getCurrentValue() {
    if (!_scrollController.hasClients) return widget.initialWeight;
    final offset = _scrollController.offset;
    final value = _minWeight + (offset / _itemWidth / 10);
    return double.parse(value.toStringAsFixed(1));
  }

  void _calculateValue() {
    final newValue = _getCurrentValue();
    if ((newValue * 10).round() % 1 == 0) {
      // Simple check to reduce haptic spam
      // HapticFeedback.selectionClick(); // Can enable for tick feel
    }
    widget.onWeightChanged(newValue);
    setState(() {}); // Rebuild for text update
  }
}
