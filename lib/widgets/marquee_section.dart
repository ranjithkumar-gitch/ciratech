import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MarqueeSection extends StatefulWidget {
  const MarqueeSection({super.key});

  @override
  State<MarqueeSection> createState() => _MarqueeSectionState();
}

class _MarqueeSectionState extends State<MarqueeSection>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 15),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = [
      'Flutter',
      '·',
      'TensorFlow',
      '·',
      'Python',
      '·',
      'Dart',
      '·',
      'Firebase',
      '·',
      'OpenAI',
      '·',
      'Node.js',
      '·',
      'FastAPI',
      '·',
      'LangChain',
      '·',
      'PyTorch',
      '·',
      'AWS',
      '·',
      'Docker',
    ];
    // duplicate to fill
    final repeated = List<String>.from(items)..addAll(items);

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [const Color(0xFFF4F8FD), const Color(0xFFEEF7F7)],
        ),
        border: Border(
          top: BorderSide(
            color: const Color(0xFF0F4C81).withValues(alpha: 0.12),
          ),
          bottom: BorderSide(
            color: const Color(0xFF0F4C81).withValues(alpha: 0.10),
          ),
        ),
      ),
      padding: const EdgeInsets.symmetric(vertical: 18),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          double fontSize = 14;
          double speed = 15;
          if (width < 600) {
            fontSize = 12;
            speed = 20;
          } else if (width < 900) {
            fontSize = 13;
            speed = 18;
          }
          // adjust controller duration based on speed
          _controller.duration = Duration(seconds: speed.toInt());

          return Column(
            children: [
              Text(
                'Trusted Technologies',
                style: GoogleFonts.manrope(
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.1,
                  color: const Color(0xFF203650),
                  fontSize: fontSize + 1,
                ),
              ),
              const SizedBox(height: 10),
              ClipRect(
                child: SizedBox(
                  height: fontSize + 22,
                  child: AnimatedBuilder(
                    animation: _controller,
                    builder: (context, child) {
                      return Transform.translate(
                        offset: Offset(-_controller.value * width, 0),
                        child: child,
                      );
                    },
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      physics: const NeverScrollableScrollPhysics(),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: repeated
                            .map(
                              (t) => Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: fontSize / 3,
                                ),
                                child: t == '·'
                                    ? Text(
                                        t,
                                        style: GoogleFonts.manrope(
                                          fontSize: fontSize + 2,
                                          color: const Color(0xFF6A8098),
                                          fontWeight: FontWeight.w800,
                                        ),
                                      )
                                    : Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: fontSize,
                                          vertical: 5,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.white.withValues(
                                            alpha: 0.8,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            999,
                                          ),
                                          border: Border.all(
                                            color: const Color(
                                              0xFF0F4C81,
                                            ).withValues(alpha: 0.13),
                                          ),
                                        ),
                                        child: Text(
                                          t,
                                          style: GoogleFonts.manrope(
                                            fontSize: fontSize,
                                            fontWeight: FontWeight.w700,
                                            color: const Color(0xFF29415E),
                                          ),
                                        ),
                                      ),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
