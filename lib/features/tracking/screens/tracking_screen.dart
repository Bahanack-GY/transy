import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../../core/theme/colors.dart';

class TrackingScreen extends StatefulWidget {
  const TrackingScreen({super.key});

  @override
  State<TrackingScreen> createState() => _TrackingScreenState();
}

class _TrackingScreenState extends State<TrackingScreen> {
  final _searchController = TextEditingController();
  bool _hasSearched = false;

  // Simulated tracking data
  final List<_TrackingStep> _steps = [
    _TrackingStep(
      title: 'Livré / Clôturé',
      subtitle: 'Le client a récupéré sa marchandise',
      date: '',
      isDone: false,
      isCurrent: false,
    ),
    _TrackingStep(
      title: 'Prêt pour retrait',
      subtitle: 'Paiement validé — disponible en agence',
      date: '',
      isDone: false,
      isCurrent: false,
    ),
    _TrackingStep(
      title: 'En attente de validation',
      subtitle: 'Preuve de paiement en cours de vérification',
      date: '',
      isDone: false,
      isCurrent: false,
    ),
    _TrackingStep(
      title: 'Arrivé à destination',
      subtitle: 'Colis réceptionné à Yaoundé, Cameroun',
      date: '18 Oct 2025, 09:23',
      isDone: true,
      isCurrent: true,
    ),
    _TrackingStep(
      title: 'En Transit',
      subtitle: 'Vol GZ-DLA 4521 — ETA 4h',
      date: '15 Oct 2025, 14:00',
      isDone: true,
      isCurrent: false,
    ),
    _TrackingStep(
      title: 'Réceptionné (Origine)',
      subtitle: 'Pesé et scanné à Guangzhou — 2.3 kg',
      date: '12 Oct 2025, 10:45',
      isDone: true,
      isCurrent: false,
    ),
    _TrackingStep(
      title: 'Pré-enregistré',
      subtitle: 'Déclaration effectuée par le client',
      date: '10 Oct 2025, 18:30',
      isDone: true,
      isCurrent: false,
    ),
  ];

  void _search() {
    if (_searchController.text.isNotEmpty) {
      setState(() => _hasSearched = true);
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          const SizedBox(height: 20),
          // Header
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              'Suivi de colis',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              'Entrez votre numéro de colis pour suivre son avancement.',
              style: TextStyle(
                fontSize: 13,
                color: AppColors.textHint.withValues(alpha: 0.8),
                height: 1.4,
              ),
            ),
          ),
          const SizedBox(height: 24),
          // Search bar
          _buildSearchBar(),
          const SizedBox(height: 24),
          // Content
          Expanded(
            child: _hasSearched ? _buildTrackingResult() : _buildEmptyState(),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          Expanded(
            child: Container(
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
              child: TextField(
                controller: _searchController,
                onSubmitted: (_) => _search(),
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                  fontSize: 14,
                ),
                decoration: InputDecoration(
                  hintText: 'Ex: D314315783',
                  hintStyle: TextStyle(
                    color: AppColors.textHint.withValues(alpha: 0.5),
                    fontSize: 14,
                  ),
                  prefixIcon: const Icon(
                    LucideIcons.search,
                    color: AppColors.textHint,
                    size: 18,
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 16,
                  ),
                  border: InputBorder.none,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          GestureDetector(
            onTap: _search,
            child: Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: AppColors.textPrimary,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.textPrimary.withValues(alpha: 0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: const Icon(
                LucideIcons.arrowRight,
                color: Colors.white,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: AppColors.searchBackground,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              LucideIcons.packageSearch,
              color: AppColors.textHint,
              size: 44,
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Rechercher un colis',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Saisissez un numéro de suivi\npour voir la timeline de votre colis.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              color: AppColors.textHint.withValues(alpha: 0.8),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 80),
        ],
      ),
    );
  }

  Widget _buildTrackingResult() {
    return ListView(
      padding: const EdgeInsets.only(bottom: 150),
      children: [
        // Package info card
        _buildPackageInfoCard(),
        const SizedBox(height: 20),
        // Timeline header
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            'TIMELINE',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              color: AppColors.textHint,
              letterSpacing: 1.2,
            ),
          ),
        ),
        const SizedBox(height: 16),
        // Timeline
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: _steps.asMap().entries.map((entry) {
              return _buildTimelineItem(entry.key, entry.value);
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildPackageInfoCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.textPrimary,
            AppColors.textPrimary.withValues(alpha: 0.85),
          ],
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.textPrimary.withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    LucideIcons.package,
                    color: Colors.white,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _searchController.text,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Mac Mini M4 Pro',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.7),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF10B981),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Arrivé',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  _buildInfoCol('Origine', '🇨🇳 Guangzhou'),
                  _buildInfoDivider(),
                  _buildInfoCol('Destination', '🇨🇲 Yaoundé'),
                  _buildInfoDivider(),
                  _buildInfoCol('Poids', '2.3 kg'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCol(String label, String value) {
    return Expanded(
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.5),
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoDivider() {
    return Container(
      width: 1,
      height: 30,
      color: Colors.white.withValues(alpha: 0.15),
    );
  }

  Widget _buildTimelineItem(int index, _TrackingStep step) {
    final isLast = index == _steps.length - 1;

    Color dotColor;
    Color lineColor;
    if (step.isCurrent) {
      dotColor = AppColors.cta;
      lineColor = AppColors.searchBackground;
    } else if (step.isDone) {
      dotColor = AppColors.success;
      lineColor = AppColors.success.withValues(alpha: 0.25);
    } else {
      dotColor = AppColors.searchBackground;
      lineColor = AppColors.searchBackground;
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Dot + line
        SizedBox(
          width: 28,
          child: Column(
            children: [
              Container(
                width: step.isCurrent ? 18 : 14,
                height: step.isCurrent ? 18 : 14,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: dotColor,
                  border: step.isCurrent
                      ? Border.all(
                          color: AppColors.cta.withValues(alpha: 0.25),
                          width: 4,
                        )
                      : null,
                  boxShadow: step.isCurrent
                      ? [
                          BoxShadow(
                            color: AppColors.cta.withValues(alpha: 0.3),
                            blurRadius: 8,
                          ),
                        ]
                      : null,
                ),
                child: step.isDone && !step.isCurrent
                    ? const Center(
                        child: Icon(
                          LucideIcons.check,
                          color: Colors.white,
                          size: 10,
                        ),
                      )
                    : null,
              ),
              if (!isLast) Container(width: 2, height: 52, color: lineColor),
            ],
          ),
        ),
        const SizedBox(width: 14),
        // Content
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(bottom: isLast ? 0 : 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  step.title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: step.isCurrent
                        ? FontWeight.w800
                        : FontWeight.w600,
                    color: step.isDone
                        ? AppColors.textPrimary
                        : AppColors.textHint,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  step.subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: step.isDone
                        ? AppColors.textHint.withValues(alpha: 0.9)
                        : AppColors.textHint.withValues(alpha: 0.5),
                    height: 1.4,
                  ),
                ),
                if (step.date.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    step.date,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: step.isCurrent
                          ? AppColors.cta
                          : AppColors.textHint.withValues(alpha: 0.7),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _TrackingStep {
  final String title;
  final String subtitle;
  final String date;
  final bool isDone;
  final bool isCurrent;

  const _TrackingStep({
    required this.title,
    required this.subtitle,
    required this.date,
    required this.isDone,
    required this.isCurrent,
  });
}
