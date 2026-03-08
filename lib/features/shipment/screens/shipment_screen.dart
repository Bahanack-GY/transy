import 'package:flutter/material.dart';
import '../../../../core/theme/colors.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../home/widgets/search_bar.dart';
import '../widgets/shipment_item_card.dart';
import 'delivery_detail_screen.dart';

class ShipmentScreen extends StatefulWidget {
  const ShipmentScreen({super.key});

  @override
  State<ShipmentScreen> createState() => _ShipmentScreenState();
}

class _ShipmentScreenState extends State<ShipmentScreen> {
  int _selectedFilterIndex = 0;
  final List<String> _filters = ['Tous', 'En transit', 'En cours', 'Livré'];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Mes Colis',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.searchBackground),
                  ),
                  child: const Icon(
                    LucideIcons.moreVertical,
                    size: 20,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),

          // Search Bar
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: CustomSearchBar(),
          ),
          const SizedBox(height: 24),

          // Filters
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              children: List.generate(_filters.length, (index) {
                final isSelected = _selectedFilterIndex == index;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      _selectedFilterIndex = index;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 12),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.textPrimary : Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: isSelected
                            ? Colors.transparent
                            : AppColors.searchBackground,
                      ),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.1),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ]
                          : null,
                    ),
                    child: Text(
                      _filters[index],
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: isSelected
                            ? FontWeight.w600
                            : FontWeight.w500,
                        color: isSelected ? Colors.white : AppColors.textHint,
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 24),

          // Shipment List
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(left: 24, right: 24, bottom: 150),
              children: [
                ShipmentItemCard(
                  id: 'D314315783',
                  name: 'Mac Mini M4 Pro',
                  status: 'En transit',
                  statusImagePath: 'assets/images/package-icon.jpg',
                  imagePath:
                      'assets/images/trackpackage.png', // Fallback as a 3D box
                  dateStart: '18 Oct 2025',
                  dateEnd: 'Estimé : 19 Oct 2025',
                  locationStart: 'Jawhra, Jeddah',
                  locationEnd: 'Diriyah, Riyadh',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const DeliveryDetailScreen(
                          id: 'D314315783',
                          status: 'En transit',
                          imagePath: 'assets/images/trackpackage.png',
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),
                ShipmentItemCard(
                  id: 'H314315796',
                  name: 'Sonos Speaker',
                  status: 'En cours',
                  statusImagePath: 'assets/images/package-icon.jpg',
                  imagePath:
                      'assets/images/trackpackage.png', // Fallback 3D box
                  dateStart: '18 Oct 2025',
                  dateEnd: 'Estimé : 19 Oct 2025',
                  locationStart: 'Diriyah, Riyadh',
                  locationEnd: 'Jawhra, Jeddah',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const DeliveryDetailScreen(
                          id: 'H314315796',
                          status: 'En cours',
                          imagePath: 'assets/images/trackpackage.png',
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),
                ShipmentItemCard(
                  id: 'B314315764',
                  name: 'DJI Drone',
                  status: 'Livré',
                  statusImagePath: 'assets/images/package-icon.jpg',
                  imagePath:
                      'assets/images/trackpackage.png', // Fallback 3D box
                  dateStart: '18 Oct 2025',
                  dateEnd: 'Estimé : 19 Oct 2025',
                  locationStart: 'Diriyah, Riyadh',
                  locationEnd: 'Jawhra, Jeddah',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const DeliveryDetailScreen(
                          id: 'B314315764',
                          status: 'Livré',
                          imagePath: 'assets/images/trackpackage.png',
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
