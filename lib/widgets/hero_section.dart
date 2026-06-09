import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'blob.dart';

class HeroSection extends StatelessWidget {
  final Animation<double> fadeAnimation;
  final Animation<Offset> slideAnimation;
  const HeroSection({
    super.key,
    required this.fadeAnimation,
    required this.slideAnimation,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final isMobile = width < 900;
        final horizontalPadding = isMobile ? 20.0 : 40.0;
        final titleSize = isMobile ? 38.0 : 58.0;

        return Stack(
          children: [
            Container(
              height: isMobile ? 760 : 720,
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFFF7FAFF),
                    Color(0xFFEAF2FB),
                    Color(0xFFF7FBFB),
                  ],
                ),
              ),
            ),
            Positioned(
              top: -90,
              left: -40,
              child: Blob(
                size: 300,
                colors: [
                  const Color(0xFF0F4C81).withValues(alpha: 0.15),
                  const Color(0xFF64C3C3).withValues(alpha: 0.12),
                ],
              ),
            ),
            Positioned(
              bottom: -140,
              right: -70,
              child: Blob(
                size: 360,
                colors: [
                  const Color(0xFF0AA6A6).withValues(alpha: 0.16),
                  const Color(0xFF3A6DA8).withValues(alpha: 0.10),
                ],
              ),
            ),
            FadeTransition(
              opacity: fadeAnimation,
              child: SlideTransition(
                position: slideAnimation,
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1200),
                    child: Padding(
                      padding: EdgeInsets.fromLTRB(
                        horizontalPadding,
                        isMobile ? 56 : 82,
                        horizontalPadding,
                        84,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.90),
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(
                                color: const Color(
                                  0xFF0F4C81,
                                ).withValues(alpha: 0.16),
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 28,
                                  height: 28,
                                  clipBehavior: Clip.antiAlias,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFEAF2FB),
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                      color: const Color(
                                        0xFF0F4C81,
                                      ).withValues(alpha: 0.16),
                                    ),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(3),
                                    child: Image.asset(
                                      'assets/cira.png',
                                      fit: BoxFit.contain,
                                      errorBuilder:
                                          (context, error, stackTrace) =>
                                              const Center(
                                                child: Icon(
                                                  Icons.broken_image_outlined,
                                                  size: 14,
                                                ),
                                              ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'CIRA TECH SYSTEMS',
                                  style: GoogleFonts.manrope(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 0.8,
                                    color: const Color(0xFF1E344F),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 10),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.78),
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(
                                color: const Color(
                                  0xFF0F4C81,
                                ).withValues(alpha: 0.18),
                              ),
                            ),
                            child: Text(
                              'INDIA HQ · HYDERABAD · GLOBAL DELIVERY',
                              style: GoogleFonts.manrope(
                                fontSize: 12,
                                letterSpacing: 1.0,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF29415E),
                              ),
                            ),
                          ),
                          const SizedBox(height: 18),
                          RichText(
                            text: TextSpan(
                              style: GoogleFonts.spaceGrotesk(
                                fontSize: titleSize,
                                height: 1.04,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF0D1C31),
                              ),
                              children: [
                                const TextSpan(
                                  text: 'Premium AI and Flutter\n',
                                ),
                                TextSpan(
                                  text: 'Engineering for Modern Products',
                                  style: TextStyle(
                                    foreground: Paint()
                                      ..shader =
                                          const LinearGradient(
                                            colors: [
                                              Color(0xFF0F4C81),
                                              Color(0xFF0AA6A6),
                                            ],
                                          ).createShader(
                                            const Rect.fromLTWH(0, 0, 600, 100),
                                          ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 18),
                          ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 760),
                            child: Text(
                              'CIRA Tech Systems helps startups and enterprise teams ship resilient digital products with AI-driven workflows, high-performance Flutter experiences, and delivery-grade engineering support.',
                              style: GoogleFonts.manrope(
                                fontSize: isMobile ? 16 : 18,
                                height: 1.7,
                                color: const Color(0xFF3A4D67),
                              ),
                            ),
                          ),
                          const SizedBox(height: 28),
                          Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: [
                              ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF0F4C81),
                                  foregroundColor: Colors.white,
                                ),
                                onPressed: () {},
                                icon: const Icon(Icons.calendar_month_rounded),
                                label: const Text('Book a Consultation'),
                              ),
                              OutlinedButton.icon(
                                onPressed: () {},
                                icon: const Icon(Icons.grid_view_rounded),
                                label: const Text('View Services'),
                              ),
                            ],
                          ),
                          const SizedBox(height: 36),
                          Wrap(
                            spacing: 14,
                            runSpacing: 14,
                            children: const [
                              _Stat(num: '50+', label: 'Projects Delivered'),
                              _Stat(num: '30+', label: 'Senior Consultants'),
                              _Stat(num: '12', label: 'Industries Served'),
                              _Stat(num: '100%', label: 'Client Retention'),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 24,
              left: 0,
              right: 0,
              child: Column(
                children: [
                  Text(
                    'Scroll',
                    style: GoogleFonts.manrope(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.1,
                      color: const Color(0xFF5D7087),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    width: 2,
                    height: 34,
                    decoration: BoxDecoration(
                      color: const Color(0xFF96A7BC),
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _Stat extends StatelessWidget {
  final String num;
  final String label;
  const _Stat({required this.num, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 170,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF0F4C81).withValues(alpha: 0.10),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            num,
            style: GoogleFonts.spaceGrotesk(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF0F4C81),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.manrope(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF5A6F86),
            ),
          ),
        ],
      ),
    );
  }
}
