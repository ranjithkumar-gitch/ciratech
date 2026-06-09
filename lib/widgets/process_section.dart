import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProcessSection extends StatelessWidget {
  const ProcessSection({super.key});

  Widget _step(BuildContext context, String num, String title, String desc) {
    return Container(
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
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor,
              borderRadius: BorderRadius.circular(999),
            ),
            alignment: Alignment.center,
            child: Text(
              num,
              style: GoogleFonts.spaceGrotesk(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 20,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.spaceGrotesk(
                    fontSize: 24,
                    color: const Color(0xFF0F2038),
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  desc,
                  style: GoogleFonts.manrope(
                    fontSize: 15,
                    height: 1.65,
                    color: const Color(0xFF3E536D),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 56, horizontal: 24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: Column(
            children: [
              Text(
                'OUR PROCESS',
                style: GoogleFonts.manrope(
                  fontSize: 12,
                  color: const Color(0xFF607489),
                  letterSpacing: 1.2,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'From Discovery to Scalable Delivery',
                textAlign: TextAlign.center,
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 36,
                  color: const Color(0xFF0F2037),
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 24),
              Column(
                children: [
                  _step(
                    context,
                    '1',
                    'Discovery Call',
                    'We align on goals, constraints, and expected outcomes in a focused 30-minute consultation.',
                  ),
                  const SizedBox(height: 14),
                  _step(
                    context,
                    '2',
                    'Solution Design',
                    'Our architects create a clear roadmap with milestones, responsibilities, and measurable outcomes.',
                  ),
                  const SizedBox(height: 14),
                  _step(
                    context,
                    '3',
                    'Agile Execution',
                    'We build in short iterations with frequent demos, quality checks, and transparent progress reporting.',
                  ),
                  const SizedBox(height: 14),
                  _step(
                    context,
                    '4',
                    'Launch and Scale',
                    'We deploy, monitor, and optimize your product while helping your team and infrastructure scale safely.',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
