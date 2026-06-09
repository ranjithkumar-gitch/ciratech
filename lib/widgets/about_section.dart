import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  Widget _buildCard(
    BuildContext context,
    IconData icon,
    String title,
    String subtitle,
  ) {
    return Container(
      width: 170,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.93),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Theme.of(context).primaryColor.withValues(alpha: 0.12),
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF132238).withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 30, color: Theme.of(context).primaryColor),
          const SizedBox(height: 8),
          Text(
            title,
            style: GoogleFonts.spaceGrotesk(
              fontWeight: FontWeight.w700,
              color: const Color(0xFF122A45),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: GoogleFonts.manrope(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF61758C),
            ),
          ),
        ],
      ),
    );
  }

  Widget _leftVisual(BuildContext context) {
    return Column(
      children: [
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _buildCard(
              context,
              Icons.bolt_rounded,
              'AI Solutions',
              'LLMs · Vision · NLP',
            ),
            _buildCard(
              context,
              Icons.phone_android_rounded,
              'Flutter Apps',
              'iOS · Android · Web',
            ),
            _buildCard(
              context,
              Icons.groups_2_rounded,
              'Expert Staffing',
              'Senior engineers on demand',
            ),
          ],
        ),
        const SizedBox(height: 18),
        SizedBox(
          width: 200,
          height: 200,
          child: Image.asset(
            'assets/cira.png',
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) => const Center(
              child: Icon(
                Icons.broken_image_outlined,
                size: 34,
                color: Color(0xFF0F4C81),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFF7FAFE), Color(0xFFF4F8FD)],
        ),
      ),
      padding: const EdgeInsets.symmetric(vertical: 56, horizontal: 24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final isNarrow = constraints.maxWidth < 920;

              return isNarrow
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _leftVisual(context),
                        const SizedBox(height: 30),
                        const _AboutCopy(),
                      ],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: _leftVisual(context)),
                        const SizedBox(width: 34),
                        const Expanded(child: _AboutCopy()),
                      ],
                    );
            },
          ),
        ),
      ),
    );
  }
}

class _AboutCopy extends StatelessWidget {
  const _AboutCopy();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'WHO WE ARE',
          style: GoogleFonts.manrope(
            fontSize: 12,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.2,
            color: const Color(0xFF5B7086),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Building Tomorrow\'s Tech, Today',
          style: GoogleFonts.spaceGrotesk(
            fontSize: 36,
            height: 1.1,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF0F2037),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'CIRA Tech Systems is a Hyderabad-based technology company at the forefront of Artificial Intelligence and Flutter development. We partner with businesses to architect, build, and scale intelligent applications that deliver real value.',
          style: GoogleFonts.manrope(
            fontSize: 16,
            height: 1.7,
            color: const Color(0xFF3A4D67),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Whether you need a seasoned consultant to steer your AI strategy, hands-on developers for on-job support, or a dedicated team through our staffing solutions, CIRA has you covered.',
          style: GoogleFonts.manrope(
            fontSize: 16,
            height: 1.7,
            color: const Color(0xFF3A4D67),
          ),
        ),
        const SizedBox(height: 20),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _Pillar(text: 'AI-first approach to every product'),
            _Pillar(text: 'End-to-end Flutter development expertise'),
            _Pillar(text: 'Agile delivery with transparent communication'),
            _Pillar(text: 'Flexible engagement models for every scale'),
          ],
        ),
      ],
    );
  }
}

class _Pillar extends StatelessWidget {
  final String text;

  const _Pillar({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Container(
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              color: const Color(0xFF0F4C81).withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: const Icon(
              Icons.check_rounded,
              size: 14,
              color: Color(0xFF0F4C81),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: GoogleFonts.manrope(
                fontSize: 15,
                color: const Color(0xFF2C415A),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
