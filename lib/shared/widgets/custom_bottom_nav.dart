import 'package:flutter/material.dart';
import '../../core/theme/colors.dart';
import 'package:ionicons/ionicons.dart';
import '../../features/delivery/screens/new_delivery_screen.dart';

class CustomBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CustomBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.bottomNavBackground,
        borderRadius: BorderRadius.circular(40),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            offset: const Offset(0, 8),
            blurRadius: 20,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildNavItem(
            icon: Ionicons.home_outline,
            label: 'Accueil',
            index: 0,
          ),
          _buildNavItem(icon: Ionicons.cube_outline, label: 'Colis', index: 1),
          _buildCenterAction(),
          _buildNavItem(
            icon: Ionicons.location_outline,
            label: 'Suivi',
            index: 2,
          ),
          _buildNavItem(
            icon: Ionicons.person_outline,
            label: 'Profil',
            index: 3,
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required int index,
  }) {
    final isSelected = currentIndex == index;
    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isSelected
                  ? Colors.white
                  : AppColors.textHint.withValues(alpha: 0.5),
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isSelected
                    ? Colors.white
                    : AppColors.textHint.withValues(alpha: 0.5),
                fontSize: 10,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCenterAction() {
    return Builder(
      builder: (context) => GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              fullscreenDialog: true,
              builder: (context) => const NewDeliveryScreen(),
            ),
          );
        },
        child: Container(
          height: 56,
          width: 56,
          decoration: BoxDecoration(
            color: AppColors.bottomNavBackground,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.cta, width: 3),
          ),
          child: const Icon(Ionicons.add, color: AppColors.cta, size: 28),
        ),
      ),
    );
  }
}
