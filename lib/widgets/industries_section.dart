import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'common.dart';

class IndustriesSection extends StatelessWidget {
  const IndustriesSection({super.key});

  static const _cards = [
    (
      'United Arab Emirates & Saudi Arabia',
      'GCC Enterprise',
      'SAP implementation and AMS support for enterprises running finance, supply chain, and HR on SAP across UAE and KSA entities.',
    ),
    (
      'United States',
      'US Professionals',
      'Job support for professionals and new hires across US-based teams, matched to consultants during US working hours.',
    ),
    (
      'GCC ↔ US',
      'Cross-Border Rollouts',
      'Programs spanning a Gulf headquarters and a US subsidiary — one team, one standard, coordinated across both clocks.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.bg,
        border: Border(top: BorderSide(color: AppColors.line)),
      ),
      child: SectionWrap(
        padding: const EdgeInsets.symmetric(vertical: 96, horizontal: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHead(
              eyebrow: 'Markets We Serve',
              title: 'Deep in two markets, not spread across twenty.',
            ),
            const SizedBox(height: 52),
            LayoutBuilder(
              builder: (context, constraints) {
                final isMobile = constraints.maxWidth < 920;
                final cardWidgets = [
                  for (final c in _cards)
                    _IndustryCard(flag: c.$1, title: c.$2, desc: c.$3),
                ];
                return Container(
                  decoration: const BoxDecoration(
                    border: Border.fromBorderSide(
                      BorderSide(color: AppColors.line),
                    ),
                  ),
                  child: isMobile
                      ? Column(children: cardWidgets)
                      : Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            for (final w in cardWidgets) Expanded(child: w),
                          ],
                        ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _IndustryCard extends StatelessWidget {
  final String flag;
  final String title;
  final String desc;
  const _IndustryCard({
    required this.flag,
    required this.title,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 32),
      decoration: const BoxDecoration(
        color: AppColors.panel,
        border: Border(
          right: BorderSide(color: AppColors.line),
          bottom: BorderSide(color: AppColors.line),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            flag.toUpperCase(),
            style: monoStyle(
              fontSize: 11,
              color: AppColors.accentBlue,
              letterSpacing: 0.9,
            ),
          ),
          const SizedBox(height: 12),
          Text(title, style: headingStyle(fontSize: 19)),
          const SizedBox(height: 8),
          Text(
            desc,
            style: bodyStyle(fontSize: 14.5, color: AppColors.inkSoft),
          ),
        ],
      ),
    );
  }
}
