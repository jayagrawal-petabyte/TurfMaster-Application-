import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class BookingSuccessScreen extends StatelessWidget {
  const BookingSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.canvasCream,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 40),
                // Success Icon
                const Icon(
                  Icons.check_circle,
                  size: 80,
                  color: AppColors.greenAccent,
                ),
                const SizedBox(height: 16),
                Text(
                  'Booking Confirmed!',
                  style: AppTextStyles.h1Heading.copyWith(color: AppColors.houseGreen),
                ),
                const SizedBox(height: 24),

                // Ticket Card
                Container(
                  width: double.infinity,
                  constraints: const BoxConstraints(maxWidth: 400),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.14),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                      BoxShadow(
                        color: Colors.black.withOpacity(0.24),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // QR Section
                      Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          children: [
                            Text(
                              'BOOKING ID: #TM-88293',
                              style: AppTextStyles.labelSmall.copyWith(
                                color: AppColors.outline,
                                letterSpacing: 2,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Container(
                              width: 192,
                              height: 192,
                              decoration: BoxDecoration(
                                color: AppColors.canvasCeramic,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              padding: const EdgeInsets.all(12),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.network(
                                  'https://lh3.googleusercontent.com/aida-public/AB6AXuCOxMDeWpAF0-TcO0Z6rpFizdV5oPzZ4PpKR_vYJcRr5rhch06ZcL5a0X5pbeOGuxD4wh6v6JZpMUjOeXh-zD84dqTEY3_0gjHlmgRLNteXfy2ldaGGAfX2Rlz0UoWynsIpnDSHmCO0NFNT0-fLXVAWrhBxouLQChRHslXbcxcq4X_yTzO-m0Ge-TNHcCdtaQXz4c73rRvK-rDug1eoKmRHwAN_D3-4DdRIqZ1n2NwubwrAaytctE5Jv74R0fZkOXQ3cwp7XUAW5uE',
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => Container(
                                    color: AppColors.canvasCeramic,
                                    child: const Icon(Icons.qr_code_2, size: 120, color: AppColors.houseGreen),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Present this code at the facility entrance.',
                              style: AppTextStyles.microCaption.copyWith(color: AppColors.outlineVariant),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),

                      // Dashed Divider with cutouts
                      Stack(
                        children: [
                          Container(
                            width: double.infinity,
                            height: 2,
                            child: CustomPaint(
                              painter: _DashedLinePainter(),
                            ),
                          ),
                          Positioned(
                            left: -12,
                            top: -11,
                            child: Container(
                              width: 24,
                              height: 24,
                              decoration: const BoxDecoration(
                                color: AppColors.canvasCream,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                          Positioned(
                            right: -12,
                            top: -11,
                            child: Container(
                              width: 24,
                              height: 24,
                              decoration: const BoxDecoration(
                                color: AppColors.canvasCream,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ],
                      ),

                      // Summary Section
                      Container(
                        color: AppColors.surfaceCool,
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: [
                            _summaryRow('Activity', 'Cricket'),
                            Container(
                              height: 1,
                              color: AppColors.canvasCeramic,
                              margin: const EdgeInsets.symmetric(vertical: 8),
                            ),
                            _summaryRow('Date', 'May 12'),
                            Container(
                              height: 1,
                              color: AppColors.canvasCeramic,
                              margin: const EdgeInsets.symmetric(vertical: 8),
                            ),
                            _summaryRow('Time', '8:00 AM'),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // CTA Button
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 400),
                  child: SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pushNamedAndRemoveUntil(context, '/dashboard', (r) => false),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.greenAccent,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
                      elevation: 4,
                      shadowColor: const Color(0x4D00754A),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Go to My Bookings',
                            style: AppTextStyles.labelSmall.copyWith(color: Colors.white)),
                        const SizedBox(width: 8),
                        const Icon(Icons.arrow_forward, size: 18),
                      ],
                    ),
                  ),
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _summaryRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: AppTextStyles.bodyBase.copyWith(color: AppColors.outline)),
          Text(value, style: AppTextStyles.labelSmall.copyWith(color: AppColors.houseGreen)),
        ],
      ),
    );
  }
}

class _DashedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.canvasCeramic
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    const dashWidth = 8.0;
    const dashSpace = 4.0;
    double startX = 0;

    while (startX < size.width) {
      canvas.drawLine(
        Offset(startX, 0),
        Offset(startX + dashWidth, 0),
        paint,
      );
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
