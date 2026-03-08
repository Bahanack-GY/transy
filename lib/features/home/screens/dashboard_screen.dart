import 'package:flutter/material.dart';
import '../widgets/action_cards_row.dart';
import '../widgets/current_shipment_card.dart';
import '../widgets/header_location.dart';
import '../widgets/recent_shipment_list.dart';
import '../widgets/search_bar.dart';
import '../../shipment/screens/delivery_detail_screen.dart';
import '../../delivery/screens/new_delivery_screen.dart';

class DashboardScreen extends StatelessWidget {
  final VoidCallback? onSeeAllShipments;
  final VoidCallback? onGoToTracking;

  const DashboardScreen({
    super.key,
    this.onSeeAllShipments,
    this.onGoToTracking,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 20),
        children: [
          const HeaderLocation(),
          const SizedBox(height: 24),
          const CustomSearchBar(),
          const SizedBox(height: 32),
          ActionCardsRow(
            onNewDelivery: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const NewDeliveryScreen(),
                ),
              );
            },
            onTrackPackage: onGoToTracking,
          ),
          const SizedBox(height: 32),
          CurrentShipmentCard(
            onSeeAll: onSeeAllShipments,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const DeliveryDetailScreen(
                    id: 'H314315796',
                    status: 'En transit',
                    imagePath: 'assets/images/current-shipment.png',
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 32),
          RecentShipmentList(onSeeAll: onSeeAllShipments),
          const SizedBox(height: 150), // Bottom padding for floating nav
        ],
      ),
    );
  }
}
