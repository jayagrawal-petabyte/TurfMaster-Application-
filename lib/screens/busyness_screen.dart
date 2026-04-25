import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class BusynessScreen extends StatelessWidget {
  const BusynessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final busynessData = [
      {'time': '6 AM', 'value': 0.15, 'level': 'low'},
      {'time': '7 AM', 'value': 0.25, 'level': 'low'},
      {'time': '8 AM', 'value': 0.55, 'level': 'medium'},
      {'time': '9 AM', 'value': 0.70, 'level': 'medium'},
      {'time': '10 AM', 'value': 0.85, 'level': 'high'},
      {'time': '11 AM', 'value': 0.95, 'level': 'high'},
      {'time': '12 PM', 'value': 0.90, 'level': 'high'},
      {'time': '1 PM', 'value': 0.65, 'level': 'medium'},
      {'time': '2 PM', 'value': 0.45, 'level': 'low'},
      {'time': '3 PM', 'value': 0.30, 'level': 'low'},
      {'time': '4 PM', 'value': 0.60, 'level': 'medium'},
      {'time': '5 PM', 'value': 0.85, 'level': 'high'},
      {'time': '6 PM', 'value': 0.95, 'level': 'high'},
      {'time': '7 PM', 'value': 0.75, 'level': 'medium'},
      {'time': '8 PM', 'value': 0.50, 'level': 'medium'},
      {'time': '9 PM', 'value': 0.30, 'level': 'low'},
      {'time': '10 PM', 'value': 0.10, 'level': 'low'},
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Text('Turf Busyness',
              style: AppTextStyles.h1Heading.copyWith(color: AppColors.houseGreen)),
          const SizedBox(height: 4),
          Text('Main Athletic Field • Today',
              style: AppTextStyles.bodyBase.copyWith(color: AppColors.outline)),
          const SizedBox(height: 24),

          // Legend
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: AppShadows.card,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _legendItem(AppColors.greenLight, 'Low'),
                _legendItem(AppColors.greenAccent, 'Medium'),
                _legendItem(AppColors.houseGreen, 'High'),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Timeline
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: AppShadows.card,
            ),
            child: Column(
              children: busynessData.map((data) {
                final isCurrent = data['time'] == '12 PM';
                final value = data['value'] as double;
                final level = data['level'] as String;

                Color barColor;
                switch (level) {
                  case 'high':
                    barColor = AppColors.houseGreen;
                    break;
                  case 'medium':
                    barColor = AppColors.greenAccent;
                    break;
                  default:
                    barColor = AppColors.greenLight;
                }

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 56,
                        child: Text(
                          data['time'] as String,
                          textAlign: TextAlign.right,
                          style: (isCurrent
                                  ? AppTextStyles.labelSmall
                                  : AppTextStyles.labelSmall)
                              .copyWith(
                            color: isCurrent ? AppColors.onSurface : AppColors.outlineVariant,
                            fontWeight: isCurrent ? FontWeight.w700 : FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Container(
                          height: 40,
                          decoration: BoxDecoration(
                            color: AppColors.canvasCeramic,
                            borderRadius: BorderRadius.circular(50),
                            border: isCurrent
                                ? Border.all(color: AppColors.starbucksGreen, width: 2)
                                : null,
                          ),
                          child: FractionallySizedBox(
                            alignment: Alignment.centerLeft,
                            widthFactor: value,
                            child: Container(
                              decoration: BoxDecoration(
                                color: barColor,
                                borderRadius: BorderRadius.circular(50),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _legendItem(Color color, String label) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Text(label, style: AppTextStyles.labelSmall.copyWith(color: AppColors.onSurfaceVariant)),
      ],
    );
  }
}
