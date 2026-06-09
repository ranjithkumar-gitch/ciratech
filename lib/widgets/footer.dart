import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF091523), Color(0xFF0B1B2D)],
        ),
      ),
      padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              LayoutBuilder(
                builder: (context, constraints) {
                  final isNarrow = constraints.maxWidth < 880;
                  if (isNarrow) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _brandBlock(context),
                        const SizedBox(height: 22),
                        Wrap(
                          spacing: 26,
                          runSpacing: 20,
                          children: [
                            _linkColumn('Services', const [
                              'AI Consulting',
                              'Flutter Development',
                              'On-Job Support',
                              'Staffing Solutions',
                              'Cloud and DevOps',
                            ]),
                            _linkColumn('Company', const [
                              'About Us',
                              'Why CIRA',
                              'Our Process',
                              'Careers',
                              'Contact',
                            ]),
                            _linkColumn('Expertise', const [
                              'Artificial Intelligence',
                              'Machine Learning',
                              'Flutter and Dart',
                              'LLM Integration',
                              'Mobile Development',
                            ]),
                          ],
                        ),
                      ],
                    );
                  }
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 2, child: _brandBlock(context)),
                      Expanded(
                        child: _linkColumn('Services', const [
                          'AI Consulting',
                          'Flutter Development',
                          'On-Job Support',
                          'Staffing Solutions',
                          'Cloud and DevOps',
                        ]),
                      ),
                      Expanded(
                        child: _linkColumn('Company', const [
                          'About Us',
                          'Why CIRA',
                          'Our Process',
                          'Careers',
                          'Contact',
                        ]),
                      ),
                      Expanded(
                        child: _linkColumn('Expertise', const [
                          'Artificial Intelligence',
                          'Machine Learning',
                          'Flutter and Dart',
                          'LLM Integration',
                          'Mobile Development',
                        ]),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 24),
              Divider(color: Colors.white.withValues(alpha: 0.22)),
              const SizedBox(height: 12),
              LayoutBuilder(
                builder: (context, constraints) {
                  final isNarrow = constraints.maxWidth < 720;
                  if (isNarrow) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '© 2026 CIRA Tech Systems. All rights reserved.',
                          style: GoogleFonts.manrope(
                            fontSize: 12,
                            color: Colors.white.withValues(alpha: 0.72),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            _footerLink('Privacy Policy'),
                            const SizedBox(width: 10),
                            _footerLink('Terms of Service'),
                          ],
                        ),
                      ],
                    );
                  }
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '© 2026 CIRA Tech Systems. All rights reserved.',
                        style: GoogleFonts.manrope(
                          fontSize: 12,
                          color: Colors.white.withValues(alpha: 0.72),
                        ),
                      ),
                      Row(
                        children: [
                          _footerLink('Privacy Policy'),
                          const SizedBox(width: 10),
                          _footerLink('Terms of Service'),
                        ],
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _brandBlock(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: const Color(0xFFEAF2FB),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.white.withValues(alpha: 0.26)),
              ),
              clipBehavior: Clip.antiAlias,
              child: Padding(
                padding: const EdgeInsets.all(3),
                child: Image.asset(
                  'assets/cira.png',
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) => const Center(
                    child: Icon(Icons.broken_image_outlined, size: 16),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              'CIRA',
              style: GoogleFonts.manrope(
                fontSize: 20,
                color: Colors.white,
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              ' Tech',
              style: GoogleFonts.manrope(
                fontSize: 20,
                color: const Color(0xFF56C7C7),
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          'Building intelligent software solutions for a smarter tomorrow. Based in Hyderabad, serving clients globally.',
          style: GoogleFonts.manrope(
            fontSize: 14,
            height: 1.6,
            color: Colors.white.withValues(alpha: 0.75),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Made with passion in Hyderabad, India',
          style: GoogleFonts.manrope(
            fontSize: 12,
            color: Colors.white.withValues(alpha: 0.70),
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _linkColumn(String heading, List<String> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          heading,
          style: GoogleFonts.spaceGrotesk(
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        ...items.map((t) => _footerLink(t)),
      ],
    );
  }

  Widget _footerLink(String text) {
    return TextButton(
      onPressed: () {},
      style: TextButton.styleFrom(
        foregroundColor: Colors.white.withValues(alpha: 0.72),
        padding: EdgeInsets.zero,
        minimumSize: const Size(0, 30),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      child: Text(
        text,
        style: GoogleFonts.manrope(fontSize: 13, fontWeight: FontWeight.w600),
      ),
    );
  }
}
