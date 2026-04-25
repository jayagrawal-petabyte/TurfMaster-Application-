import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'widgets/bottom_nav_bar.dart';
import 'widgets/top_app_bar.dart';
import 'screens/login_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/sport_detail_screen.dart';
import 'screens/booking_confirmation_screen.dart';
import 'screens/booking_success_screen.dart';
import 'screens/busyness_screen.dart';
import 'screens/coach_chat_screen.dart';
import 'screens/equipment_screen.dart';
import 'screens/my_bookings_screen.dart';
import 'screens/notifications_screen.dart';
import 'screens/payment_screen.dart';
import 'screens/profile_screen.dart';

void main() {
  runApp(const TurfMasterApp());
}

class TurfMasterApp extends StatelessWidget {
  const TurfMasterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TurfMaster',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginScreen(),
        '/dashboard': (context) => const AppShell(),
        '/sport-detail': (context) => const SportDetailScreen(),
        '/booking-confirmation': (context) => const BookingConfirmationScreen(),
        '/booking-success': (context) => const BookingSuccessScreen(),
        '/payment': (context) => const PaymentScreen(),
        '/notifications': (context) => const NotificationsScreen(),
      },
    );
  }
}

/// Shell widget that wraps tabbed screens with the bottom navigation bar
class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    DashboardScreen(),
    MyBookingsScreen(),
    EquipmentScreen(),
    CoachChatScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Top App Bar
          TurfMasterAppBar(
            showNotificationBadge: true,
            onNotificationPressed: () {
              Navigator.pushNamed(context, '/notifications');
            },
          ),

          // Main Content
          Expanded(
            child: IndexedStack(
              index: _currentIndex,
              children: _screens,
            ),
          ),
        ],
      ),

      // Bottom Navigation
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
        },
      ),

      // Floating Action Button (Frap style)
      floatingActionButton: _currentIndex == 0 || _currentIndex == 1
          ? Container(
              width: 56,
              height: 56,
              margin: const EdgeInsets.only(bottom: 8),
              child: FloatingActionButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/sport-detail');
                },
                backgroundColor: AppColors.greenAccent,
                elevation: 8,
                shape: const CircleBorder(),
                child: const Icon(Icons.add, color: Colors.white, size: 28),
              ),
            )
          : null,
    );
  }
}
