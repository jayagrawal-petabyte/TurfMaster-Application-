import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
      child: Column(
        children: [
          // Profile Header
          Column(
            children: [
              Container(
                width: 96,
                height: 96,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 4),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipOval(
                  child: Image.network(
                    'https://lh3.googleusercontent.com/aida-public/AB6AXuDSSkXpKhuZhTiJtCWN9_0vCQ9u3nR5XqMlpflVKdSgMYYJiFzKJe8KiSqaYFeX3AN-77AKTfEPgee7ROhbXTDyAh2-tOirHvLmkZiE3ZEAe0ljxTzFzZ4kFXPfottGAqkEF4GjKxUTIlG-qZ13YffHxba1sOdi4KOTFVj563bZ9024uFjJgr2URde87dY0CXh5gKHVK2i6T2v5kVSqkaoXJUF5JCiWs33YFsZTF9OtvESimPiozPb1GnNeUS-5G-7SdkRUJX-cPVM',
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: AppColors.surfaceContainer,
                      child: const Icon(Icons.person, size: 48, color: AppColors.greenAccent),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text('Alex',
                  style: AppTextStyles.h1Heading.copyWith(color: AppColors.onSurface)),
              const SizedBox(height: 4),
              Text('Net ID: alex_varsity',
                  style: AppTextStyles.bodyBase.copyWith(color: AppColors.outline)),
            ],
          ),
          const SizedBox(height: 40),

          // Menu Items
          _menuItem(
            icon: Icons.event,
            label: 'My Bookings',
            onTap: () {},
          ),
          const SizedBox(height: 12),
          _menuItem(
            icon: Icons.payments,
            label: 'Payment History',
            onTap: () {},
          ),
          const SizedBox(height: 12),
          _menuItem(
            icon: Icons.settings,
            label: 'Settings',
            onTap: () {},
          ),
          const SizedBox(height: 12),
          Container(
            height: 1,
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            color: AppColors.outlineVariant.withOpacity(0.3),
          ),
          const SizedBox(height: 12),
          _menuItem(
            icon: Icons.logout,
            label: 'Logout',
            isDestructive: true,
            onTap: () {
              Navigator.pushReplacementNamed(context, '/');
            },
          ),
        ],
      ),
    );
  }

  Widget _menuItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 2,
              offset: const Offset(0, 1),
            ),
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(
                  icon,
                  color: isDestructive
                      ? AppColors.semanticRed
                      : AppColors.primaryContainer,
                ),
                const SizedBox(width: 16),
                Text(
                  label,
                  style: AppTextStyles.labelSmall.copyWith(
                    color: isDestructive
                        ? AppColors.semanticRed
                        : AppColors.onSurface,
                  ),
                ),
              ],
            ),
            if (!isDestructive)
              const Icon(Icons.chevron_right, color: AppColors.outline),
          ],
        ),
      ),
    );
  }
}
