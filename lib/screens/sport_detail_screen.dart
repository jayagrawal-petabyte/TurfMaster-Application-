import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SportDetailScreen extends StatefulWidget {
  const SportDetailScreen({super.key});

  @override
  State<SportDetailScreen> createState() => _SportDetailScreenState();
}

class _SportDetailScreenState extends State<SportDetailScreen> {
  int _selectedDateIndex = 0;
  int _selectedSlotIndex = 0;

  final List<Map<String, String>> _dates = [
    {'day': 'Mon', 'date': '12'},
    {'day': 'Tue', 'date': '13'},
    {'day': 'Wed', 'date': '14'},
    {'day': 'Thu', 'date': '15'},
    {'day': 'Fri', 'date': '16'},
    {'day': 'Sat', 'date': '17'},
  ];

  final List<Map<String, dynamic>> _slots = [
    {'time': '08:00 AM', 'status': 'available'},
    {'time': '10:00 AM', 'status': 'available'},
    {'time': '12:00 PM', 'status': 'booked'},
    {'time': '02:00 PM', 'status': 'filling'},
    {'time': '04:00 PM', 'status': 'available'},
    {'time': '06:00 PM', 'status': 'booked'},
    {'time': '08:00 PM', 'status': 'filling'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.canvasCream,
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              // App Bar
              SliverAppBar(
                expandedHeight: 200,
                pinned: true,
                backgroundColor: AppColors.canvasCream.withOpacity(0.95),
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back, color: AppColors.starbucksGreen),
                  onPressed: () => Navigator.pop(context),
                ),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.ios_share, color: AppColors.starbucksGreen),
                    onPressed: () {},
                  ),
                ],
                title: Text('Cricket', style: AppTextStyles.h1Heading.copyWith(color: AppColors.textBlack)),
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        'https://lh3.googleusercontent.com/aida-public/AB6AXuBxL2XjCkHgZqtLgv3SpKWchE-vZSB4z7S0mWUA0rG3yyAWDVUPP6zunbfnjkX7Z_we-PHOLzWrKZ534begXAicUmIXC6Z-PiJSDYxtGRLKQfGh-WnCD1F8uflGZbvIaqbTHdLLt1Aae8YhD-AqD6raHyVIXbig_SJjs4BrnN2TFQxi5rxG-Zpv6-4uWXAEhiyrRmG0ylsSNjhJPAB_1DgEQsNCa4pXunFq6dXVQEDgY5KlH2rDHHz2oaX7H7kNNRNfQ_GEZOEkgNI',
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          color: AppColors.surfaceContainer,
                          child: const Icon(Icons.sports_cricket, size: 64, color: AppColors.greenAccent),
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              AppColors.canvasCream.withOpacity(0.8),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 120),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title card
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: AppShadows.card,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Main Oval Pitch',
                                    style: AppTextStyles.h2Heading.copyWith(color: AppColors.textBlack)),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    const Icon(Icons.location_on, size: 18, color: AppColors.textBlackSoft),
                                    const SizedBox(width: 4),
                                    Text('University Sports Complex',
                                        style: AppTextStyles.bodyBase.copyWith(color: AppColors.textBlackSoft)),
                                  ],
                                ),
                              ],
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.greenLight,
                                borderRadius: BorderRadius.circular(50),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.star, size: 16, color: AppColors.starbucksGreen),
                                  const SizedBox(width: 4),
                                  Text('4.8', style: AppTextStyles.labelSmall.copyWith(color: AppColors.starbucksGreen)),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),

                      // Date Selector
                      Text('SELECT DATE',
                          style: AppTextStyles.labelSmall.copyWith(
                              color: AppColors.textBlack, letterSpacing: 1.2)),
                      const SizedBox(height: 16),
                      SizedBox(
                        height: 88,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: _dates.length,
                          separatorBuilder: (_, __) => const SizedBox(width: 16),
                          itemBuilder: (context, index) {
                            final isSelected = _selectedDateIndex == index;
                            return GestureDetector(
                              onTap: () => setState(() => _selectedDateIndex = index),
                              child: Container(
                                width: 72,
                                decoration: BoxDecoration(
                                  color: isSelected ? AppColors.starbucksGreen : Colors.white,
                                  borderRadius: BorderRadius.circular(16),
                                  border: isSelected
                                      ? null
                                      : Border.all(color: AppColors.surfaceVariant),
                                  boxShadow: AppShadows.card,
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      _dates[index]['day']!,
                                      style: AppTextStyles.microCaption.copyWith(
                                        color: isSelected ? AppColors.greenLight : AppColors.textBlackSoft,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      _dates[index]['date']!,
                                      style: AppTextStyles.h1Heading.copyWith(
                                        color: isSelected ? Colors.white : AppColors.textBlack,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 32),

                      // Time Slots
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('AVAILABLE SLOTS',
                              style: AppTextStyles.labelSmall.copyWith(
                                  color: AppColors.textBlack, letterSpacing: 1.2)),
                          Text('2 hrs duration',
                              style: AppTextStyles.microCaption.copyWith(color: AppColors.textBlackSoft)),
                        ],
                      ),
                      const SizedBox(height: 16),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 8,
                          mainAxisSpacing: 8,
                          childAspectRatio: 2.5,
                        ),
                        itemCount: _slots.length,
                        itemBuilder: (context, index) {
                          final slot = _slots[index];
                          final status = slot['status'] as String;
                          final isBooked = status == 'booked';
                          final isFilling = status == 'filling';
                          final isSelected = _selectedSlotIndex == index && !isBooked;

                          return GestureDetector(
                            onTap: isBooked
                                ? null
                                : () => setState(() => _selectedSlotIndex = index),
                            child: Container(
                              decoration: BoxDecoration(
                                color: isBooked
                                    ? AppColors.surfaceVariant
                                    : isFilling
                                        ? AppColors.goldLightest
                                        : isSelected
                                            ? AppColors.greenLight.withOpacity(0.3)
                                            : Colors.white,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: isBooked
                                      ? Colors.transparent
                                      : isFilling
                                          ? AppColors.goldStatus
                                          : isSelected
                                              ? AppColors.starbucksGreen
                                              : AppColors.outlineVariant,
                                  width: isSelected ? 2 : 1,
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  slot['time'] as String,
                                  style: AppTextStyles.labelSmall.copyWith(
                                    color: isBooked
                                        ? AppColors.outline
                                        : AppColors.textBlack,
                                    decoration: isBooked
                                        ? TextDecoration.lineThrough
                                        : null,
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 12),

                      // Legend
                      Row(
                        children: [
                          _legendDot(Colors.white, AppColors.outlineVariant, 'Available'),
                          const SizedBox(width: 16),
                          _legendDot(AppColors.surfaceVariant, null, 'Booked'),
                          const SizedBox(width: 16),
                          _legendDot(AppColors.goldStatus, null, 'Filling Fast'),
                        ],
                      ),
                      const SizedBox(height: 32),

                      // Insights
                      _buildInsightCard(
                        icon: Icons.groups,
                        iconBg: AppColors.greenLight,
                        iconColor: AppColors.starbucksGreen,
                        title: 'Current Occupancy',
                        value: '65%',
                        subtitle: 'Moderate',
                        progressValue: 0.65,
                      ),
                      const SizedBox(height: 16),
                      _buildInsightCard(
                        icon: Icons.schedule,
                        iconBg: AppColors.surfaceContainer,
                        iconColor: AppColors.textBlackSoft,
                        title: 'Avg. Waiting Time',
                        value: '15',
                        subtitle: 'mins',
                      ),
                      const SizedBox(height: 16),

                      // Equipment
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: AppShadows.card,
                          border: Border.all(color: AppColors.surfaceContainer),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.sports_cricket, color: AppColors.starbucksGreen),
                                const SizedBox(width: 8),
                                Text('EQUIPMENT AVAILABILITY',
                                    style: AppTextStyles.labelSmall.copyWith(
                                        color: AppColors.textBlack, letterSpacing: 1.2)),
                              ],
                            ),
                            const SizedBox(height: 16),
                            _equipmentRow('Bats', 5, 10, AppColors.starbucksGreen),
                            _equipmentRow('Balls', 12, 20, AppColors.starbucksGreen),
                            _equipmentRow('Stumps', 2, 6, AppColors.goldStatus),
                            _equipmentRow('Helmets', 0, 8, AppColors.semanticRed),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // Bottom Action Bar
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.95),
                border: Border(top: BorderSide(color: AppColors.surfaceVariant)),
                boxShadow: AppShadows.bottomNav,
              ),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('Total Price',
                          style: AppTextStyles.microCaption.copyWith(color: AppColors.textBlackSoft)),
                      Text('\$45.00',
                          style: AppTextStyles.h1Heading.copyWith(color: AppColors.textBlack)),
                    ],
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    child: SizedBox(
                      height: 52,
                      child: ElevatedButton(
                        onPressed: () => Navigator.pushNamed(context, '/booking-confirmation'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.greenAccent,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
                          elevation: 4,
                          shadowColor: const Color(0x3300754A),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('Book Now', style: AppTextStyles.labelSmall.copyWith(color: Colors.white)),
                            const SizedBox(width: 8),
                            const Icon(Icons.arrow_forward, size: 18),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _legendDot(Color color, Color? borderColor, String label) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            border: borderColor != null ? Border.all(color: borderColor) : null,
          ),
        ),
        const SizedBox(width: 6),
        Text(label, style: AppTextStyles.microCaption.copyWith(color: AppColors.textBlackSoft)),
      ],
    );
  }

  Widget _buildInsightCard({
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required String title,
    required String value,
    required String subtitle,
    double? progressValue,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: AppShadows.card,
      ),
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
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.microCaption.copyWith(color: AppColors.textBlackSoft)),
                const SizedBox(height: 4),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(value, style: AppTextStyles.h2Heading.copyWith(color: AppColors.textBlack)),
                    const SizedBox(width: 8),
                    Text(subtitle, style: AppTextStyles.microCaption.copyWith(color: AppColors.starbucksGreen)),
                  ],
                ),
                if (progressValue != null) ...[
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: progressValue,
                      backgroundColor: AppColors.surfaceVariant,
                      valueColor: const AlwaysStoppedAnimation(AppColors.starbucksGreen),
                      minHeight: 6,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _equipmentRow(String name, int available, int total, Color dotColor) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(name, style: AppTextStyles.bodyBase.copyWith(color: AppColors.textBlack)),
          Row(
            children: [
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: '$available',
                      style: AppTextStyles.labelSmall.copyWith(color: AppColors.textBlack),
                    ),
                    TextSpan(
                      text: '/$total',
                      style: AppTextStyles.bodyBase.copyWith(
                          color: AppColors.textBlackSoft, fontWeight: FontWeight.w400),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
