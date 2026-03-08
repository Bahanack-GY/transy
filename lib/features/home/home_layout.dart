import 'package:flutter/material.dart';
import '../../core/theme/colors.dart';
import 'screens/dashboard_screen.dart';
import '../../shared/widgets/custom_bottom_nav.dart';
import '../shipment/screens/shipment_screen.dart';
import '../profile/screens/profile_screen.dart';
import '../tracking/screens/tracking_screen.dart';

class HomeLayout extends StatefulWidget {
  const HomeLayout({super.key});

  @override
  State<HomeLayout> createState() => _HomeLayoutState();
}

class _HomeLayoutState extends State<HomeLayout> {
  int _currentIndex = 0;

  List<Widget> get _pages => [
    DashboardScreen(
      onSeeAllShipments: () => _onNavTap(1),
      onGoToTracking: () => _onNavTap(2),
    ),
    const ShipmentScreen(),
    const TrackingScreen(),
    const ProfileScreen(),
  ];

  void _onNavTap(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: _pages[_currentIndex],
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: CustomBottomNav(
        currentIndex: _currentIndex,
        onTap: _onNavTap,
      ),
    );
  }
}
