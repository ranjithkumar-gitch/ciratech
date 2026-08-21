import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'common.dart';

class TestimonialsSection extends StatelessWidget {
  const TestimonialsSection({super.key});

  static const _testimonials = [
    (
      '"CIRA has been very responsive whenever I needed support. The team understood the SAP requirements quickly and helped me complete tasks with clear and practical guidance."',
      'SAP Functional Consultant · United States',
    ),
    (
      '"CIRA provided reliable SAP functional support throughout our engagement. Their team was professional, responsive, and able to work effectively with our project timelines."',
      'Project Manager · GCC',
    ),
    (
      '"Working with CIRA has been smooth and convenient. Their availability across US and India time zones made it easy to get support when we needed it."',
      'SAP Consultant · United States',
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
              eyebrow: 'Client Voices',
              title: 'What teams say once the support becomes routine.',
            ),
            const SizedBox(height: 48),
            LayoutBuilder(
              builder: (context, constraints) {
                final isMobile = constraints.maxWidth < 920;
                final cards = [
                  for (final t in _testimonials)
                    _TestimonialCard(quote: t.$1, who: t.$2),
                ];
                if (isMobile) {
                  return Column(
                    children: [
                      for (final c in cards)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 24),
                          child: c,
                        ),
                    ],
                  );
                }
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (var i = 0; i < cards.length; i++) ...[
                      if (i > 0) const SizedBox(width: 24),
                      Expanded(child: cards[i]),
                    ],
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _TestimonialCard extends StatelessWidget {
  final String quote;
  final String who;
  const _TestimonialCard({required this.quote, required this.who});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 190),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 26),
      decoration: BoxDecoration(
        color: AppColors.panel,
        border: Border.all(color: AppColors.line),
        boxShadow: [
          BoxShadow(
            color: AppColors.navyDeep.withValues(alpha: 0.05),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(quote, style: bodyStyle(fontSize: 15)),
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Text(
              who,
              style: monoStyle(
                fontSize: 12.5,
                color: AppColors.inkSoft,
                letterSpacing: 0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
