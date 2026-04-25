import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class TurfMasterAppBar extends StatelessWidget implements PreferredSizeWidget {
  final bool showNotificationBadge;
  final VoidCallback? onMenuPressed;
  final VoidCallback? onNotificationPressed;

  const TurfMasterAppBar({
    super.key,
    this.showNotificationBadge = false,
    this.onMenuPressed,
    this.onNotificationPressed,
  });

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade200, width: 1),
        ),
        boxShadow: AppShadows.card,
      ),
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: 64,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: onMenuPressed,
                  child: const Icon(
                    Icons.grid_view_rounded,
                    color: AppColors.starbucksGreen,
                    size: 24,
                  ),
                ),
                Text(
                  'TurfMaster',
                  style: GoogleFonts.manrope(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: AppColors.starbucksGreen,
                    letterSpacing: -0.5,
                  ),
                ),
                GestureDetector(
                  onTap: onNotificationPressed,
                  child: Stack(
                    children: [
                      const Icon(
                        Icons.notifications_outlined,
                        color: AppColors.starbucksGreen,
                        size: 24,
                      ),
                      if (showNotificationBadge)
                        Positioned(
                          right: 0,
                          top: 0,
                          child: Container(
                            width: 10,
                            height: 10,
                            decoration: BoxDecoration(
                              color: AppColors.semanticRed,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.grey.shade50,
                                width: 2,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
