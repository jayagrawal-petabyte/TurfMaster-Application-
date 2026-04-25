import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class MyBookingsScreen extends StatefulWidget {
  const MyBookingsScreen({super.key});

  @override
  State<MyBookingsScreen> createState() => _MyBookingsScreenState();
}

class _MyBookingsScreenState extends State<MyBookingsScreen> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('My Bookings',
                  style: AppTextStyles.h1Heading.copyWith(color: AppColors.onSurface)),
              const SizedBox(height: 8),
              Text('Manage your upcoming games and view past history.',
                  style: AppTextStyles.bodyBase.copyWith(color: AppColors.textBlackSoft)),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Tab bar
        Container(
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: AppColors.surfaceVariant)),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              _buildTab('Upcoming', 0, hasNotification: true),
              const SizedBox(width: 32),
              _buildTab('Past', 1),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // Bookings list
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              // Active booking
              _buildBookingCard(
                title: 'Premium Cricket Oval',
                date: 'May 12, 8:00 AM',
                location: 'North Campus Sports Complex',
                status: 'Active',
                isActive: true,
                imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuC5qF9DaWzIJ829F1MEFmyThyOmBurgdxySNxbeuBVe1ZFBoM8XQy1DAziZx0Trz6nraRzy0L_5tonzVYj7Y56H4Hre6raVhYWCEo6h_mzM2vS4YUM6PXkxswkJb2A0VKBULrxU-08B2eIrKZH_hgE5HO9OsQYM4xcf7BPIBl4E9hwR9rJTzXTWA2AMeSAK9lotCgRZ_PkoE1PkLNeDVg3eDs_eMaCh8NFCsZwR9kVeijqfpMbCixyVJOeyZ7rzZlSZt9dg8O0BQC4',
              ),
              const SizedBox(height: 16),

              // Completed booking
              _buildBookingCard(
                title: 'Indoor Football Arena',
                date: 'May 10, 4:00 PM',
                location: 'Ref: #TM-2938',
                status: 'Completed',
                isActive: false,
                imageUrl: 'https://lh3.googleusercontent.com/aida-public/AB6AXuAp-77wBTURrUKd1VzyZpBhljsdk5M20qRcHjIW0f390S8KXCiFh7aMiD-K7mgl7zRyVRicgmjcbFM0soQ_8w-o5x7Jmh_hUfW5L0BGgRBk41aSVnSebXA6_SxmtQlBvYbyVk7smsWMyB7UvqdaVTRHizKmbypqvuZxU4Hee-QiVUpNs3UVufg3SwSPJZ2aDI3l73hnqs2HvS-ATjiRoaDm2DSPHiW45S4roP6RmjBLPvpNXkQkNhb-8m12SH6bjxIw2E6qcuMClaw',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTab(String label, int index, {bool hasNotification = false}) {
    final isSelected = _selectedTab == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedTab = index),
      child: Container(
        padding: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isSelected ? AppColors.primary : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: Row(
          children: [
            Text(
              label,
              style: AppTextStyles.labelSmall.copyWith(
                color: isSelected ? AppColors.primary : AppColors.textBlackSoft,
              ),
            ),
            if (hasNotification) ...[
              const SizedBox(width: 6),
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppColors.semanticRed,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildBookingCard({
    required String title,
    required String date,
    required String location,
    required String status,
    required bool isActive,
    required String imageUrl,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: AppShadows.cardSubtle,
        border: Border.all(color: AppColors.surfaceVariant.withOpacity(0.4)),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (isActive)
                Container(
                  width: 6,
                  height: 88,
                  margin: const EdgeInsets.only(right: 8),
                  decoration: BoxDecoration(
                    color: AppColors.greenAccent,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              // Image
              Container(
                width: 88,
                height: 88,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.surfaceVariant.withOpacity(0.5)),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: ColorFiltered(
                    colorFilter: isActive
                        ? const ColorFilter.mode(Colors.transparent, BlendMode.multiply)
                        : const ColorFilter.matrix([
                            0.7, 0, 0, 0, 0,
                            0, 0.7, 0, 0, 0,
                            0, 0, 0.7, 0, 0,
                            0, 0, 0, 0.8, 0,
                          ]),
                    child: Image.network(
                      imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: AppColors.surfaceContainer,
                        child: const Icon(Icons.sports, color: AppColors.greenAccent),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),

              // Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(title,
                              style: AppTextStyles.bodyLg.copyWith(
                                  color: AppColors.onSurface, fontWeight: FontWeight.w700),
                              overflow: TextOverflow.ellipsis),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                          decoration: BoxDecoration(
                            color: isActive ? AppColors.greenLight : AppColors.surfaceVariant,
                            borderRadius: BorderRadius.circular(50),
                          ),
                          child: Text(
                            status,
                            style: AppTextStyles.microCaption.copyWith(
                              color: isActive ? AppColors.starbucksGreen : AppColors.onSurfaceVariant,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.calendar_month, size: 18, color: AppColors.textBlackSoft),
                        const SizedBox(width: 8),
                        Text(date, style: AppTextStyles.bodyBase.copyWith(color: AppColors.textBlackSoft)),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          isActive ? Icons.location_on : Icons.receipt_long,
                          size: 16,
                          color: AppColors.outline,
                        ),
                        const SizedBox(width: 8),
                        Text(location, style: AppTextStyles.microCaption.copyWith(color: AppColors.outline)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (isActive) ...[
            const SizedBox(height: 16),
            Divider(color: AppColors.surfaceVariant),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.onSurface,
                    side: const BorderSide(color: AppColors.outline),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                  ),
                  child: Text('Cancel', style: AppTextStyles.labelSmall),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.greenAccent,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                    elevation: 4,
                    shadowColor: const Color(0x3300754A),
                  ),
                  child: Text('Reschedule',
                      style: AppTextStyles.labelSmall.copyWith(color: Colors.white)),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
