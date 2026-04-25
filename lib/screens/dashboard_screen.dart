import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Greeting
          Text(
            'Good morning, Alex',
            style: AppTextStyles.h1Heading.copyWith(color: AppColors.primary),
          ),
          const SizedBox(height: 16),

          // Search Bar
          Container(
            decoration: BoxDecoration(
              color: AppColors.surfaceContainer,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 3,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search sports, turfs...',
                hintStyle: AppTextStyles.bodyBase
                    .copyWith(color: AppColors.outlineVariant),
                prefixIcon: const Icon(Icons.search,
                    color: AppColors.outlineVariant),
                border: InputBorder.none,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              ),
            ),
          ),
          const SizedBox(height: 32),

          // Discover Sports
          Text(
            'Discover Sports',
            style: AppTextStyles.h2Heading.copyWith(color: AppColors.onSurface),
          ),
          const SizedBox(height: 16),

          // Sports Grid
          GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 4 / 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              _buildSportCard(
                context,
                'Football',
                Icons.sports_soccer,
                'https://lh3.googleusercontent.com/aida-public/AB6AXuBYUdtP0YzSKJCMXKJzd9-vnRES3nLQhksdHaRBvBDQNx196Z29t7L6fzsIe5KNQuohMjcVCErIqS2GdlkpWW5lc00sr4_-_eMfZ4mPIAvTEkOwhv4nbNHJeUFh36q5brtf0hNQEZKbN5LKQ9yWQsi-LuDbhQYE54QQwqHyzsm3l6WxbfkRMnMM9SF7m45bijfCDmKkd-qH0pIhG3bSjHcdYgUj_9ABUqFmbgXOGc5Ul7W9LtL1ynkTUgK5bQmkkjtQukc0CCrwKtg',
              ),
              _buildSportCard(
                context,
                'Cricket',
                Icons.sports_cricket,
                'https://lh3.googleusercontent.com/aida-public/AB6AXuBBBHOjnNdY34HV48uk6CGndJj5QyfbFhTW76QCRszaRB3Edi1uNTuEbxu0vWNzYt7AQowlpzY4QgimGp6JsSdgi39WEK3IIo-NX2RH-XcU_bZJHTcvjJ0yxWB15Uwzs03wy_aDIqLOKFTQaJqK76uo_ER-1LNupHFK6egkdnSSNKe0FjAmglc8dFTlY2Vm0AUkH-rT-3Wikli5pbCPP5iBN-24catMthAkiC8FJzDldAo5DQenA_QViK9PcyF0ykpmyHYbPTssCIA',
              ),
              _buildSportCard(
                context,
                'Basketball',
                Icons.sports_basketball,
                'https://lh3.googleusercontent.com/aida-public/AB6AXuAh6usmDRY_8SmA2nKCPlH3I7j13Yf3HbLJ3KrQ0KRrexJoPuJnTQ6ApV0zm-E9SgvpNtbmIAEEDkxl5pLOLn-y-NGngpVm01JuZeWDFHluNzWOfjAi-zzEsqqfP5RoflUVbP86MDFij35lV5CqJNI6zcU2uiZJSTGmdVdK6n7-EtuEV2d49hnIdcLF3AnivCHCuhAPBeWPB6vNggr4RzMa8FGTaN50cT8ti1tx1ByFxar-4kCdO6QSTW9bhwX5ylK5aB5oYmS6h7o',
              ),
              _buildSportCard(
                context,
                'Badminton',
                Icons.sports_tennis,
                'https://lh3.googleusercontent.com/aida-public/AB6AXuCg3lWhHDgUHQ9S7ksat9JK1SjXyHTZkV4SbbuQ5vIWqeHFkKpz19BsVJXROcx8bWoBNRuE3Y5MfNLAz2idqsTIVuISlAfzbePSu0VHhV9B56fsta7I-WLDPtBc_VdeWVuEiGMj491SaLkmG9PHIQhFMHkNajUJ2NCuqgKADoNyMehUXn_SDSgMmPcYBT4wLPKEbUcfU6wrw0G6nl0LKK0--SsgVW8QSHodUpzdd6DSdz20hKl5OOHJdfnMDDY8Q6GQNA32R5ILsDM',
              ),
            ],
          ),
          const SizedBox(height: 32),

          // Live Turf Status
          Text(
            'Live Turf Status',
            style: AppTextStyles.h2Heading.copyWith(color: AppColors.onSurface),
          ),
          const SizedBox(height: 16),

          // Status Card
          Container(
            decoration: BoxDecoration(
              color: AppColors.houseGreen,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.12),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 16,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Stack(
              children: [
                // Background icon
                Positioned(
                  top: 0,
                  right: 0,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Icon(
                      Icons.sports_soccer,
                      size: 64,
                      color: Colors.white.withOpacity(0.1),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Football\nTurf A',
                            style: AppTextStyles.h1Heading
                                .copyWith(color: Colors.white),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.goldStatus.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(50),
                              border: Border.all(
                                color: AppColors.goldStatus.withOpacity(0.3),
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 8,
                                  height: 8,
                                  decoration: const BoxDecoration(
                                    color: AppColors.goldStatus,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  'Medium',
                                  style: AppTextStyles.labelSmall
                                      .copyWith(color: AppColors.goldLight),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          Icon(Icons.schedule,
                              color: AppColors.surfaceContainerHigh, size: 20),
                          const SizedBox(width: 8),
                          Text(
                            'Next slot: 2:00 PM',
                            style: AppTextStyles.bodyBase.copyWith(
                                color: AppColors.surfaceContainerHigh),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Icon(Icons.hourglass_empty,
                              color: AppColors.surfaceContainerHigh, size: 20),
                          const SizedBox(width: 8),
                          Text(
                            'Avg. wait: 15m',
                            style: AppTextStyles.bodyBase.copyWith(
                                color: AppColors.surfaceContainerHigh),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pushNamed(context, '/sport-detail');
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.greenAccent,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(50),
                            ),
                            elevation: 0,
                          ),
                          child: Text(
                            'Book Now',
                            style: AppTextStyles.labelSmall
                                .copyWith(color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSportCard(
      BuildContext context, String name, IconData icon, String imageUrl) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/sport-detail'),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.14),
              blurRadius: 3,
              offset: const Offset(0, 1),
            ),
            BoxShadow(
              color: Colors.black.withOpacity(0.24),
              blurRadius: 2,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.network(
                imageUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: AppColors.surfaceContainer,
                  child: Icon(icon, size: 48, color: AppColors.greenAccent),
                ),
              ),
              // Gradient overlay
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.2),
                      Colors.black.withOpacity(0.8),
                    ],
                  ),
                ),
              ),
              // Sport name
              Positioned(
                bottom: 12,
                left: 12,
                child: Text(
                  name,
                  style: AppTextStyles.labelSmall
                      .copyWith(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
