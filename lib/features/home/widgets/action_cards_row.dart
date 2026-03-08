import 'package:flutter/material.dart';
import '../../../core/theme/colors.dart';

class ActionCardsRow extends StatelessWidget {
  final VoidCallback? onNewDelivery;
  final VoidCallback? onTrackPackage;

  const ActionCardsRow({super.key, this.onNewDelivery, this.onTrackPackage});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _buildCard(
            title: 'Nouvelle\nLivraison',
            imagePath: 'assets/images/newdelivery.png',
            bgColor: Colors.white,
            onTap: onNewDelivery,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _buildCard(
            title: 'Suivre\nColis',
            imagePath: 'assets/images/trackpackage.png',
            bgColor: Colors.white,
            onTap: onTrackPackage,
          ),
        ),
      ],
    );
  }

  Widget _buildCard({
    required String title,
    required String imagePath,
    required Color bgColor,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 120,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            children: [
              Positioned(
                right: -10,
                bottom: -10,
                child: Image.asset(
                  imagePath,
                  width: 100,
                  height: 100,
                  fit: BoxFit.contain,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                    height: 1.2,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
