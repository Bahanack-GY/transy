import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../../core/theme/colors.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.only(bottom: 150),
        children: [
          _buildHeader(),
          _buildStats(),
          const SizedBox(height: 8),
          _buildSection(
            title: 'Mon Compte',
            items: [
              _ProfileItem(
                icon: LucideIcons.user,
                label: 'Informations personnelles',
                subtitle: 'Nom, Prénom, Téléphone',
                onTap: () {},
              ),
              _ProfileItem(
                icon: LucideIcons.lock,
                label: 'Sécurité',
                subtitle: 'Mot de passe, authentification',
                onTap: () {},
              ),
              _ProfileItem(
                icon: LucideIcons.mapPin,
                label: 'Adresses',
                subtitle: 'Adresses de livraison enregistrées',
                onTap: () {},
              ),
            ],
          ),
          const SizedBox(height: 8),
          _buildSection(
            title: 'Paiements',
            items: [
              _ProfileItem(
                icon: LucideIcons.creditCard,
                label: 'Historique des paiements',
                subtitle: 'Toutes vos transactions',
                onTap: () {},
              ),
              _ProfileItem(
                icon: LucideIcons.upload,
                label: 'Preuves de paiement',
                subtitle: 'Captures soumises',
                onTap: () {},
              ),
            ],
          ),
          const SizedBox(height: 8),
          _buildAgenciesSection(),
          const SizedBox(height: 8),
          _buildSection(
            title: 'Paramètres',
            items: [
              _ProfileItem(
                icon: LucideIcons.bell,
                label: 'Notifications',
                subtitle: 'Alertes & statuts de colis',
                trailing: _buildToggle(true),
              ),
              _ProfileItem(
                icon: LucideIcons.globe,
                label: 'Langue',
                subtitle: 'Français',
                onTap: () {},
              ),
              _ProfileItem(
                icon: LucideIcons.helpCircle,
                label: 'Aide & Support',
                subtitle: 'FAQ, contacter Transy',
                onTap: () {},
              ),
              _ProfileItem(
                icon: LucideIcons.fileText,
                label: 'Conditions & Tarifs',
                subtitle: 'Forfaits au kg, règles d\'envoi',
                onTap: () {},
              ),
            ],
          ),
          const SizedBox(height: 8),
          _buildLogout(context),
          const SizedBox(height: 24),
          const Center(
            child: Text(
              'Transy v1.0.0 — MVP',
              style: TextStyle(fontSize: 12, color: AppColors.textHint),
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Column(
        children: [
          // Avatar
          Stack(
            alignment: Alignment.bottomRight,
            children: [
              Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.searchBackground,
                  border: Border.all(color: Colors.white, width: 4),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: const Center(
                  child: Icon(
                    LucideIcons.user,
                    size: 38,
                    color: AppColors.textHint,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: AppColors.textPrimary,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: const Icon(
                  LucideIcons.camera,
                  color: Colors.white,
                  size: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'Jean Dupont',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            '+237 6 00 00 00 00',
            style: TextStyle(fontSize: 14, color: AppColors.textHint),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.textPrimary,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'Client B2C',
              style: TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStats() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 14,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            _buildStatItem(
              '12',
              'Total',
              AppColors.textPrimary,
              LucideIcons.package,
            ),
            _buildVerticalDivider(),
            _buildStatItem(
              '3',
              'En transit',
              AppColors.primary,
              LucideIcons.truck,
            ),
            _buildVerticalDivider(),
            _buildStatItem(
              '1',
              'En attente',
              AppColors.warning,
              LucideIcons.clock,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(
    String count,
    String label,
    Color color,
    IconData icon,
  ) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 8),
          Text(
            count,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 11,
              color: AppColors.textHint,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVerticalDivider() {
    return Container(width: 1, height: 48, color: AppColors.searchBackground);
  }

  Widget _buildSection({
    required String title,
    required List<_ProfileItem> items,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
          child: Text(
            title.toUpperCase(),
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              color: AppColors.textHint,
              letterSpacing: 1.2,
            ),
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: items.asMap().entries.map((entry) {
              final i = entry.key;
              final item = entry.value;
              return Column(
                children: [
                  _buildListTile(item),
                  if (i < items.length - 1)
                    const Divider(
                      height: 1,
                      indent: 56,
                      color: AppColors.searchBackground,
                    ),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildListTile(_ProfileItem item) {
    return GestureDetector(
      onTap: item.onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(item.icon, size: 18, color: AppColors.textPrimary),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.label,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  if (item.subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      item.subtitle!,
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textHint.withValues(alpha: 0.8),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            item.trailing ??
                (item.onTap != null
                    ? const Icon(
                        LucideIcons.chevronRight,
                        size: 16,
                        color: AppColors.textHint,
                      )
                    : const SizedBox.shrink()),
          ],
        ),
      ),
    );
  }

  Widget _buildAgenciesSection() {
    final agencies = [
      {
        'city': 'Yaoundé',
        'flag': '🇨🇲',
        'address': 'Centre Ville, Yaoundé',
        'phone': '+237 6 00 00 00 01',
      },
      {
        'city': 'Guangzhou',
        'flag': '🇨🇳',
        'address': 'Guangzhou, Chine',
        'phone': '+86 20 0000 0000',
      },
      {
        'city': 'Dubaï',
        'flag': '🇦🇪',
        'address': 'Al Quoz, Dubaï, UAE',
        'phone': '+971 4 000 0000',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(24, 16, 24, 8),
          child: Text(
            'NOS AGENCES',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              color: AppColors.textHint,
              letterSpacing: 1.2,
            ),
          ),
        ),
        SizedBox(
          height: 150,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 24),
            itemCount: agencies.length,
            itemBuilder: (context, i) {
              final agency = agencies[i];
              return Container(
                width: 200,
                margin: const EdgeInsets.only(right: 12),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColors.textPrimary,
                      AppColors.textPrimary.withValues(alpha: 0.8),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.textPrimary.withValues(alpha: 0.25),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          agency['flag']!,
                          style: const TextStyle(fontSize: 24),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          agency['city']!,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    Text(
                      agency['address']!,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.75),
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      agency['phone']!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        _buildAgencyAction(LucideIcons.mapPin),
                        const SizedBox(width: 8),
                        _buildAgencyAction(LucideIcons.phone),
                        const SizedBox(width: 8),
                        _buildAgencyAction(LucideIcons.messageCircle),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildAgencyAction(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(7),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(icon, color: Colors.white, size: 15),
    );
  }

  Widget _buildToggle(bool value) {
    return StatefulBuilder(
      builder: (context, setState) {
        bool val = value;
        return Switch(
          value: val,
          onChanged: (v) => setState(() => val = v),
          activeTrackColor: AppColors.textPrimary,
          thumbColor: WidgetStateProperty.all(Colors.white),
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        );
      },
    );
  }

  Widget _buildLogout(BuildContext context) {
    return GestureDetector(
      onTap: () {
        showDialog(
          context: context,
          builder: (ctx) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),
            title: const Text(
              'Se déconnecter ?',
              style: TextStyle(fontWeight: FontWeight.w800),
            ),
            content: const Text('Voulez-vous vraiment quitter votre compte ?'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text(
                  'Annuler',
                  style: TextStyle(color: AppColors.textHint),
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pop(ctx);
                  // TODO: trigger auth logout logic
                },
                child: const Text(
                  'Déconnexion',
                  style: TextStyle(
                    color: AppColors.error,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          color: AppColors.error.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(30),

        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(LucideIcons.logOut, color: AppColors.error, size: 18),
            const SizedBox(width: 10),
            const Text(
              'Se déconnecter',
              style: TextStyle(
                color: AppColors.error,
                fontWeight: FontWeight.w700,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileItem {
  final IconData icon;
  final String label;
  final String? subtitle;
  final VoidCallback? onTap;
  final Widget? trailing;

  const _ProfileItem({
    required this.icon,
    required this.label,
    this.subtitle,
    this.onTap,
    this.trailing,
  });
}
