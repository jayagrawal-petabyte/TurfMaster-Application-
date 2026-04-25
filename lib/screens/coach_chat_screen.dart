import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class CoachChatScreen extends StatelessWidget {
  const CoachChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Coach Profile Header
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border(bottom: BorderSide(color: AppColors.surfaceVariant)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.02),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.surface, width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: ClipOval(
                  child: Image.network(
                    'https://lh3.googleusercontent.com/aida-public/AB6AXuByieIBudom-8Vc5tUOrS7Q2b22FPZMV9LCBqEzwDSZHMRRuzlgiYRC89B67bQfnXFFuaSsdDrttT_I0N3cVBJHp5nQqFv56KEQFm93Ra9896D3kjbaaUkHHZ1mCiAWffqtKTgjsgbuOYKG56Pka-4HlDBL0osWYCVWt0Tc1Idvi_3bxh8yzU_puQG0e-gcmEJuqavo6-8KLzvLWkxji2Kpsj0x1YvgGQ-oA3d40Huj6qrHz0o3ofZV4ERCI9prnH4bFzksiFI-fxE',
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: AppColors.greenLight,
                      child: const Icon(Icons.person, color: AppColors.starbucksGreen),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Coach Sarah', style: AppTextStyles.h2Heading.copyWith(color: AppColors.onSurface)),
                    const SizedBox(height: 2),
                    Text('Cricket Specialist', style: AppTextStyles.labelSmall.copyWith(color: AppColors.outline)),
                  ],
                ),
              ),
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainer,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.info_outline, color: AppColors.onSurface, size: 20),
              ),
            ],
          ),
        ),

        // Chat Messages
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Date divider
              Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Text('Today', style: AppTextStyles.microCaption.copyWith(color: AppColors.onSurfaceVariant)),
                ),
              ),
              const SizedBox(height: 24),

              // Coach message
              _coachMessage(
                'Hi there! Looking forward to helping you improve your swing. I have some availability this week if you want to book a session.',
              ),
              const SizedBox(height: 16),

              // Time chips
              Padding(
                padding: const EdgeInsets.only(left: 40),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Suggested Times for Tomorrow',
                        style: AppTextStyles.labelSmall.copyWith(color: AppColors.outline)),
                    const SizedBox(height: 8),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _timeChip('10:00 AM', false),
                          const SizedBox(width: 8),
                          _timeChip('2:30 PM', true),
                          const SizedBox(width: 8),
                          _timeChip('4:00 PM', false),
                          const SizedBox(width: 8),
                          _timeChip('5:30 PM', false),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // User message
              _userMessage('2:30 PM works perfectly for me! Where will we meet?'),
              const SizedBox(height: 24),

              // Coach reply
              _coachMessage(
                'Great. We\'ll meet at Nets 3 & 4 at the main complex. Just tap the button below to officially request the booking and secure the spot.',
              ),
              const SizedBox(height: 80),
            ],
          ),
        ),

        // Chat Input
        Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border(top: BorderSide(color: AppColors.surfaceVariant)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.02),
                blurRadius: 16,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          child: SafeArea(
            top: false,
            child: Row(
              children: [
                const Icon(Icons.add_circle_outline, color: AppColors.outline),
                const SizedBox(width: 12),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainer,
                      borderRadius: BorderRadius.circular(50),
                      border: Border.all(color: AppColors.outlineVariant),
                    ),
                    child: Text('Type a message...',
                        style: AppTextStyles.bodyBase.copyWith(color: AppColors.outline)),
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(
                    color: AppColors.greenAccent,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.send, color: Colors.white, size: 20),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _coachMessage(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: const BoxDecoration(shape: BoxShape.circle),
          child: ClipOval(
            child: Image.network(
              'https://lh3.googleusercontent.com/aida-public/AB6AXuD1dNJnpv5yjhBwujiFfuu9nfaKygxrkU1buiuzYJDT_OGPB5Dw_UfMQDHAXWZesGC7Y96v1FP65k1uphjX-VvmLErdIxBJov7ECvuj-oj8MKG1F6DF7052i1ye4A5eBr4HdH3gJhbXMHH5joz2shn9poUk_kXkPC1tMtEsRLKJS9iWTlTh7NB5LkTCaHeK-Y1jWgZe_zVDtI7PliN6d_ydDsFzBGNHMDmLpzuQIWg8gbbip_2n6PJqSh61tTBjRMmF_E-vTaf8jo4',
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                color: AppColors.greenLight,
                child: const Icon(Icons.person, size: 16, color: AppColors.starbucksGreen),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.surfaceContainerHighest,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Text(text, style: AppTextStyles.bodyBase.copyWith(color: AppColors.onSurface)),
          ),
        ),
      ],
    );
  }

  Widget _userMessage(String text) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Flexible(
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.greenAccent,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
                bottomLeft: Radius.circular(16),
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0x00754A).withOpacity(0.15),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Text(text, style: AppTextStyles.bodyBase.copyWith(color: Colors.white)),
          ),
        ),
      ],
    );
  }

  Widget _timeChip(String time, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.greenAccent : Colors.transparent,
        borderRadius: BorderRadius.circular(50),
        border: Border.all(
          color: isSelected ? Colors.transparent : AppColors.outline,
        ),
        boxShadow: isSelected
            ? [
                BoxShadow(
                  color: const Color(0x00754A).withOpacity(0.2),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: Text(
        time,
        style: AppTextStyles.labelSmall.copyWith(
          color: isSelected ? Colors.white : AppColors.onSurface,
        ),
      ),
    );
  }
}
