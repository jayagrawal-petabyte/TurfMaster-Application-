import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.grey.shade50,
        title: Text('Notifications',
            style: AppTextStyles.h1Heading.copyWith(color: AppColors.onSurface)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.starbucksGreen),
          onPressed: () => Navigator.pop(context),
        ),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildNotificationItem(
            icon: Icons.sports_cricket,
            iconBg: AppColors.greenLight,
            iconColor: AppColors.primaryContainer,
            title: 'Booking Confirmed for Cricket',
            subtitle: 'Just now • West Oval',
            hasAccentBorder: true,
          ),
          const SizedBox(height: 12),
          _buildNotificationItem(
            icon: Icons.sports_soccer,
            iconBg: AppColors.goldLightest,
            iconColor: AppColors.goldStatus,
            title: 'Reminder: Football starts in 1 hour',
            subtitle: '1 hour ago • Main Pitch',
          ),
          const SizedBox(height: 12),
          _buildNotificationItem(
            icon: Icons.sports_tennis,
            iconBg: AppColors.surfaceContainer,
            iconColor: AppColors.outline,
            title: 'Slot available for Tennis',
            subtitle: 'Yesterday • Court 3',
            isRead: true,
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationItem({
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String title,
    required String subtitle,
    bool hasAccentBorder = false,
    bool isRead = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 3,
            offset: const Offset(0, 1),
          ),
        ],
        border: Border.all(color: AppColors.surfaceContainerHigh),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Row(
          children: [
            if (hasAccentBorder)
              Container(width: 4, height: 76, color: AppColors.greenAccent),
            Expanded(
              child: Opacity(
                opacity: isRead ? 0.8 : 1.0,
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                      hasAccentBorder ? 12 : 16, 16, 16, 16),
                  child: Row(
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
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(title,
                                style: AppTextStyles.labelSmall.copyWith(
                                    color: AppColors.onSurface)),
                            const SizedBox(height: 4),
                            Text(subtitle,
                                style: AppTextStyles.microCaption.copyWith(
                                    color: AppColors.textBlackSoft)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
