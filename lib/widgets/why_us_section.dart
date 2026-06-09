import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class WhyUsSection extends StatelessWidget {
  const WhyUsSection({super.key});

  Widget _buildCard(
    BuildContext context,
    String num,
    String title,
    String desc,
  ) {
    return Container(
      width: 370,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Theme.of(context).primaryColor.withValues(alpha: 0.12),
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF132238).withValues(alpha: 0.08),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            num,
            style: GoogleFonts.spaceGrotesk(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              color: Theme.of(context).primaryColor,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: GoogleFonts.spaceGrotesk(
              fontSize: 22,
              height: 1.2,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF0F2038),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            desc,
            style: GoogleFonts.manrope(
              fontSize: 14,
              height: 1.65,
              color: const Color(0xFF3E536D),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = [
      [
        '01',
        'AI-Native Mindset',
        'We don\'t retrofit AI onto existing systems — we design products with AI at their core, unlocking capabilities that traditional development can\'t match.',
      ],
      [
        '02',
        'Flutter Specialists',
        'Our Flutter team has shipped apps with millions of downloads. We know the framework deeply — not just the basics, but the nuances that matter in production.',
      ],
      [
        '03',
        'Hyderabad Advantage',
        'Based in Hyderabad\'s thriving tech hub, we offer world-class talent at competitive rates, with deep connections to India\'s top engineering talent pool.',
      ],
      [
        '04',
        'Flexible Engagement',
        'Choose from consulting retainers, project-based work, dedicated teams, or staffing augmentation — whichever model fits your stage and budget.',
      ],
      [
        '05',
        'Speed to Market',
        'Our lean, senior-heavy teams move fast without sacrificing quality. We deliver MVPs in weeks, not months, and scale from there.',
      ],
      [
        '06',
        'Knowledge Transfer',
        'We don\'t just build — we teach. Our on-job support and mentorship programs leave your team smarter and more capable than when we arrived.',
      ],
    ];

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 56, horizontal: 24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              Text(
                'WHAT SETS US APART',
                style: GoogleFonts.manrope(
                  fontSize: 12,
                  color: const Color(0xFF607489),
                  letterSpacing: 1.2,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'A Partner Built for Outcome-Driven Delivery',
                textAlign: TextAlign.center,
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 36,
                  color: const Color(0xFF0F2037),
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 26),
              Wrap(
                spacing: 16,
                runSpacing: 16,
                children: items
                    .map((i) => _buildCard(context, i[0], i[1], i[2]))
                    .toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
