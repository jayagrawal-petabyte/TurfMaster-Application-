import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class EquipmentScreen extends StatelessWidget {
  const EquipmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Text('Live Inventory',
              style: AppTextStyles.h1Heading.copyWith(color: AppColors.houseGreen)),
          const SizedBox(height: 12),

          // Syncing indicator
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(50),
              border: Border.all(color: AppColors.outlineVariant),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 4,
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.greenAccent.withOpacity(0.5),
                        blurRadius: 6,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Text('SYNCING DATA',
                    style: AppTextStyles.microCaption.copyWith(
                      color: AppColors.textBlackSoft,
                      letterSpacing: 1.2,
                    )),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Equipment Grid
          _buildEquipmentCard(
            icon: Icons.sports_soccer,
            name: 'Footballs',
            available: 12,
            total: 20,
            percentage: 60,
            isLowStock: false,
          ),
          const SizedBox(height: 16),
          _buildEquipmentCard(
            icon: Icons.sports_cricket,
            name: 'Cricket Bats',
            available: 8,
            total: 15,
            percentage: 53,
            isLowStock: false,
          ),
          const SizedBox(height: 16),
          _buildEquipmentCard(
            icon: Icons.sports_basketball,
            name: 'Basketballs',
            available: 5,
            total: 10,
            percentage: 50,
            isLowStock: true,
          ),
          const SizedBox(height: 16),
          _buildEquipmentCard(
            icon: Icons.sports_tennis,
            name: 'Tennis Rackets',
            available: 14,
            total: 20,
            percentage: 70,
            isLowStock: false,
          ),
        ],
      ),
    );
  }

  Widget _buildEquipmentCard({
    required IconData icon,
    required String name,
    required int available,
    required int total,
    required int percentage,
    required bool isLowStock,
  }) {
    final progressColor = isLowStock ? AppColors.error : AppColors.greenAccent;
    final countColor = isLowStock ? AppColors.error : AppColors.houseGreen;
    final iconBg = isLowStock ? AppColors.errorContainer : AppColors.greenLight;
    final iconColor = isLowStock ? AppColors.error : AppColors.primaryContainer;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.surfaceVariant),
        boxShadow: AppShadows.cardSubtle,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: iconBg,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(icon, color: iconColor),
                  ),
                  const SizedBox(width: 16),
                  Text(name,
                      style: AppTextStyles.labelSmall.copyWith(
                          color: AppColors.houseGreen, fontSize: 18)),
                ],
              ),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: '$available',
                      style: AppTextStyles.h2Heading.copyWith(color: countColor),
                    ),
                    TextSpan(
                      text: ' / $total',
                      style: AppTextStyles.bodyBase.copyWith(color: AppColors.textBlackSoft),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                isLowStock ? 'Low Stock' : 'Availability',
                style: AppTextStyles.microCaption.copyWith(
                  color: isLowStock ? AppColors.error : AppColors.textBlackSoft,
                ),
              ),
              Text(
                '$percentage%',
                style: AppTextStyles.microCaption.copyWith(
                  color: isLowStock ? AppColors.error : AppColors.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(50),
            child: LinearProgressIndicator(
              value: percentage / 100,
              backgroundColor: AppColors.surfaceContainerHigh,
              valueColor: AlwaysStoppedAnimation(progressColor),
              minHeight: 10,
            ),
          ),
        ],
      ),
    );
  }
}
