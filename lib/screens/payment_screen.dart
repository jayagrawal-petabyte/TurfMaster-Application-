import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String _selectedMethod = 'card';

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
                color: Colors.grey.shade50,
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
                            onTap: () => Navigator.pop(context),
                            child: const Icon(Icons.close, color: AppColors.starbucksGreen),
                          ),
                          Text('Checkout',
                              style: AppTextStyles.h1Heading.copyWith(
                                  color: AppColors.starbucksGreen, fontSize: 20)),
                          const SizedBox(width: 40),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // Body
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 24, 16, 120),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Total Amount
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.04),
                              blurRadius: 4,
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Text('Total Amount',
                                style: AppTextStyles.h2Heading.copyWith(color: AppColors.onSurfaceVariant)),
                            const SizedBox(height: 8),
                            Text('\$45.00',
                                style: AppTextStyles.jumbo.copyWith(
                                    color: AppColors.onSurface, letterSpacing: -1)),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Payment Method
                      Text('Payment Method',
                          style: AppTextStyles.h1Heading.copyWith(color: AppColors.onSurface)),
                      const SizedBox(height: 16),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: AppShadows.cardSubtle,
                        ),
                        child: Column(
                          children: [
                            _paymentOption(
                              icon: Icons.credit_card,
                              iconBg: AppColors.greenLight,
                              iconColor: AppColors.greenAccent,
                              title: 'Card',
                              subtitle: 'ending in 1234',
                              value: 'card',
                            ),
                            Divider(height: 1, color: AppColors.surfaceVariant),
                            _paymentOption(
                              icon: Icons.account_balance,
                              iconBg: AppColors.surfaceContainer,
                              iconColor: AppColors.outline,
                              title: 'UPI',
                              subtitle: 'University Pay',
                              value: 'upi',
                            ),
                            Divider(height: 1, color: AppColors.surfaceVariant),
                            _paymentOption(
                              icon: Icons.account_balance_wallet,
                              iconBg: AppColors.surfaceContainer,
                              iconColor: AppColors.outline,
                              title: 'Wallet',
                              subtitle: 'Available balance: \$120.00',
                              value: 'wallet',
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
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
              decoration: BoxDecoration(
                color: AppColors.canvasCream.withOpacity(0.95),
                border: Border(top: BorderSide(color: AppColors.surfaceVariant)),
              ),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () => Navigator.pushNamed(context, '/booking-success'),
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
                      Text('PAY NOW',
                          style: AppTextStyles.labelSmall.copyWith(
                              color: Colors.white, letterSpacing: 1.2)),
                      const SizedBox(width: 8),
                      const Icon(Icons.arrow_forward, size: 18),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _paymentOption({
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String title,
    required String subtitle,
    required String value,
  }) {
    return GestureDetector(
      onTap: () => setState(() => _selectedMethod = value),
      child: Container(
        padding: const EdgeInsets.all(20),
        color: _selectedMethod == value
            ? AppColors.surfaceCool
            : Colors.transparent,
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
                children: [
                  Text(title,
                      style: AppTextStyles.bodyLg.copyWith(color: AppColors.onSurface)),
                  Text(subtitle,
                      style: AppTextStyles.bodyBase.copyWith(color: AppColors.onSurfaceVariant)),
                ],
              ),
            ),
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: _selectedMethod == value
                      ? AppColors.greenAccent
                      : AppColors.outline,
                  width: 2,
                ),
              ),
              child: _selectedMethod == value
                  ? Center(
                      child: Container(
                        width: 12,
                        height: 12,
                        decoration: const BoxDecoration(
                          color: AppColors.greenAccent,
                          shape: BoxShape.circle,
                        ),
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
