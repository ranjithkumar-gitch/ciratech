import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../utils/world_clock.dart';
import 'common.dart';

class ReachSection extends StatelessWidget {
  const ReachSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.navyDeep,
      child: SectionWrap(
        padding: const EdgeInsets.symmetric(vertical: 96, horizontal: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHead(
              eyebrow: 'Global Reach',
              title: 'Built around your working hours, not ours.',
              paragraph:
                  'Our teams overlap deliberately with the Gulf morning and the US afternoon — so support is never a next-day email.',
              eyebrowColor: AppColors.accentSoft,
              titleColor: Colors.white,
              paragraphColor: Color(0xB3FFFFFF),
            ),
            const SizedBox(height: 52),
            LayoutBuilder(
              builder: (context, constraints) {
                final isMobile = constraints.maxWidth < 920;
                final cards = const [
                  _ZoneCard(
                    city: 'Delivery Hub · India',
                    zone: WorldZone.indiaIst,
                    note: 'Core engineering & SAP delivery base',
                  ),
                  _ZoneCard(
                    city: 'GCC · Dubai / Riyadh',
                    zone: WorldZone.gulfGst,
                    note: 'On-ground coordination for Gulf clients',
                  ),
                  _ZoneCard(
                    city: 'US · Eastern Time',
                    zone: WorldZone.usEastern,
                    note: 'Evening & overnight coverage for US teams',
                  ),
                ];
                return Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.12),
                    ),
                  ),
                  child: isMobile
                      ? Column(children: cards)
                      : Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: cards[0]),
                            Expanded(child: cards[1]),
                            Expanded(child: cards[2]),
                          ],
                        ),
                );
              },
            ),
            const SizedBox(height: 36),
            Row(
              children: [
                const LiveDot(),
                const SizedBox(width: 10),
                Flexible(
                  child: Text(
                    'Live session slots open across all three windows, most days of the week',
                    style: bodyStyle(
                      fontSize: 13.5,
                      color: const Color(0xBFFFFFFF),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ZoneCard extends StatelessWidget {
  final String city;
  final WorldZone zone;
  final String note;
  const _ZoneCard({required this.city, required this.zone, required this.note});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 30),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.03),
        border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            city.toUpperCase(),
            style: monoStyle(
              fontSize: 12,
              color: Colors.white.withValues(alpha: 0.55),
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 10),
          LiveClockText(
            zone: zone,
            style: headingStyle(
              fontSize: 40,
              color: AppColors.accentSoft,
              weight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            note,
            style: bodyStyle(
              fontSize: 13,
              color: Colors.white.withValues(alpha: 0.55),
            ),
          ),
        ],
      ),
    );
  }
}
