import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class BookingConfirmationScreen extends StatelessWidget {
  const BookingConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.canvasCream,
      body: Stack(
        children: [
          Column(
            children: [
              // Header
              Container(
                color: AppColors.canvasCream,
                child: SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.transparent,
                            ),
                            child: const Icon(Icons.arrow_back, color: AppColors.houseGreen),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text('Review Booking',
                            style: AppTextStyles.h1Heading.copyWith(color: AppColors.houseGreen)),
                      ],
                    ),
                  ),
                ),
              ),

              // Body
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 120),
                  child: Column(
                    children: [
                      // Hero Image
                      Container(
                        height: 160,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: AppShadows.card,
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.network(
                            'https://lh3.googleusercontent.com/aida-public/AB6AXuC4qAzgW736DAcDEmdAfjCZJ5_ZxnfvZLwcrp8wdelHTC9CkFcFU_Zdvu8ruYyuA1Swl8LFGnvHH-G-ApZu9WMkPokgILmAYQ6lk1PezQAyr_HPlhu7-BbJNibSc29nz5LGBlt8taqscNtNhXF4n9wBjA7SAAaHdNVrDTVe1unC4gw4I25iYrW8YXlsHRHPQ73ORKKS1ajHaBNPEOUvPM5ptVhsv71HlNBCCIg6IJhKn91_Qx35oDLyW7UMn4auqlIRTjzdTF4otAg',
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) => Container(
                              color: AppColors.surfaceContainer,
                              child: const Icon(Icons.sports_soccer, size: 48, color: AppColors.greenAccent),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Details Card
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: AppShadows.cardSubtle,
                          border: Border.all(color: AppColors.outlineVariant.withOpacity(0.2)),
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 48,
                                  height: 48,
                                  decoration: const BoxDecoration(
                                    color: AppColors.greenLight,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(Icons.sports_soccer, color: AppColors.greenAccent, size: 28),
                                ),
                                const SizedBox(width: 16),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Football',
                                        style: AppTextStyles.h1Heading.copyWith(color: AppColors.houseGreen)),
                                    const SizedBox(height: 4),
                                    Text('Main Varsity Field',
                                        style: AppTextStyles.bodyBase.copyWith(color: AppColors.textBlackSoft)),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),
                            Container(height: 1, color: AppColors.outlineVariant.withOpacity(0.3)),
                            const SizedBox(height: 20),
                            _detailRow(Icons.calendar_today, 'Date', 'Mon, May 20'),
                            const SizedBox(height: 16),
                            _detailRow(Icons.schedule, 'Time', '2:00 PM'),
                            const SizedBox(height: 16),
                            _detailRow(Icons.timer, 'Duration', '1 hr'),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Price Summary
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: AppShadows.cardSubtle,
                          border: Border.all(color: AppColors.outlineVariant.withOpacity(0.2)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Payment Summary',
                                style: AppTextStyles.h2Heading.copyWith(color: AppColors.houseGreen)),
                            const SizedBox(height: 20),
                            _priceRow('Base price', '\$40.00'),
                            const SizedBox(height: 8),
                            _priceRow('Tax', '\$5.00'),
                            const SizedBox(height: 16),
                            Container(height: 1, color: AppColors.outlineVariant.withOpacity(0.3)),
                            const SizedBox(height: 16),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Total', style: AppTextStyles.h1Heading.copyWith(color: AppColors.houseGreen)),
                                Text('\$45.00', style: AppTextStyles.h1Heading.copyWith(color: AppColors.houseGreen)),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // Bottom CTA
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
              decoration: BoxDecoration(
                color: AppColors.canvasCream.withOpacity(0.95),
                border: Border(top: BorderSide(color: AppColors.outlineVariant.withOpacity(0.2))),
              ),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, '/payment'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.greenAccent,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
                    elevation: 4,
                    shadowColor: const Color(0x3300754A),
                  ),
                  child: Text('CONFIRM BOOKING',
                      style: AppTextStyles.labelSmall.copyWith(color: Colors.white, letterSpacing: 1.2)),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _detailRow(IconData icon, String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(icon, size: 20, color: AppColors.textBlackSoft),
            const SizedBox(width: 12),
            Text(label, style: AppTextStyles.bodyBase.copyWith(color: AppColors.textBlackSoft)),
          ],
        ),
        Text(value, style: AppTextStyles.bodyBase.copyWith(color: AppColors.textBlack, fontWeight: FontWeight.w500)),
      ],
    );
  }

  Widget _priceRow(String label, String amount) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTextStyles.bodyBase.copyWith(color: AppColors.textBlackSoft)),
        Text(amount, style: AppTextStyles.bodyBase.copyWith(color: AppColors.textBlack)),
      ],
    );
  }
}
