import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../utils/world_clock.dart';
import 'common.dart';

class HeroSection extends StatelessWidget {
  final Animation<double> fadeAnimation;
  final Animation<Offset> slideAnimation;
  final void Function(String) onNavigate;
  const HeroSection({
    super.key,
    required this.fadeAnimation,
    required this.slideAnimation,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.bg,
      child: SectionWrap(
        padding: EdgeInsets.fromLTRB(
          32,
          MediaQuery.of(context).size.width < 920 ? 40 : 64,
          32,
          64,
        ),
        child: FadeTransition(
          opacity: fadeAnimation,
          child: SlideTransition(
            position: slideAnimation,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isMobile = constraints.maxWidth < 920;
                final copy = _HeroCopy(
                  isMobile: isMobile,
                  onNavigate: onNavigate,
                );
                final ticket = const _TicketCard();
                if (isMobile) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [copy, const SizedBox(height: 40), ticket],
                  );
                }
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(flex: 11, child: copy),
                    const SizedBox(width: 56),
                    Expanded(flex: 9, child: ticket),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _HeroCopy extends StatelessWidget {
  final bool isMobile;
  final void Function(String) onNavigate;
  const _HeroCopy({required this.isMobile, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Eyebrow(text: 'Remote · Real-Time · GCC + US'),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 620),
          child: RichText(
            text: TextSpan(
              style: headingStyle(fontSize: isMobile ? 38 : 52, height: 1.06),
              children: [
                const TextSpan(text: 'Wherever the deadline lives, '),
                TextSpan(
                  text: 'our experts are already awake.',
                  style: headingStyle(
                    fontSize: isMobile ? 38 : 52,
                    height: 1.06,
                    color: AppColors.accentCyan,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Text(
            "CIRA pairs working professionals with senior consultants for live, 1-on-1 job support — and helps enterprises implement, migrate, and run SAP. Built around the working hours of the Gulf and the United States, not around ours.",
            style: bodyStyle(fontSize: 17.5, color: AppColors.inkSoft),
          ),
        ),
        const SizedBox(height: 28),
        Wrap(
          spacing: 14,
          runSpacing: 14,
          children: [
            PrimaryButton(
              label: 'Book a Free Session',
              onTap: () => onNavigate('contact'),
            ),
            GhostButton(
              label: 'Talk to Our SAP Team',
              onTap: () => onNavigate('contact'),
            ),
          ],
        ),
        const SizedBox(height: 36),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: const [
            Chip2(label: 'UAE', pill: true),
            Chip2(label: 'Saudi Arabia', pill: true),
            Chip2(label: 'Qatar', pill: true),
            Chip2(label: 'United States', pill: true),
            Chip2(label: 'S/4HANA', pill: true),
          ],
        ),
      ],
    );
  }
}

class _TicketCard extends StatelessWidget {
  const _TicketCard();

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned(
          right: -30,
          top: -40,
          child: Container(
            width: 220,
            height: 220,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppColors.accentBlue.withValues(alpha: 0.35),
                  AppColors.accentBlue.withValues(alpha: 0.0),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          left: -20,
          bottom: -30,
          child: Container(
            width: 160,
            height: 160,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppColors.accentCyan.withValues(alpha: 0.30),
                  AppColors.accentCyan.withValues(alpha: 0.0),
                ],
              ),
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.fromLTRB(26, 26, 26, 22),
          decoration: BoxDecoration(
            color: AppColors.navyDeep,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: AppColors.navyDeep.withValues(alpha: 0.35),
                blurRadius: 60,
                offset: const Offset(0, 30),
              ),
              BoxShadow(
                color: AppColors.accentBlue.withValues(alpha: 0.18),
                blurRadius: 50,
                offset: const Offset(0, 18),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'ACTIVE SESSION',
                        style: monoStyle(
                          fontSize: 11,
                          color: AppColors.accentSoft,
                          letterSpacing: 1.1,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'SESSION #MER-2214',
                        style: monoStyle(
                          fontSize: 11,
                          color: Colors.white.withValues(alpha: 0.5),
                        ),
                      ),
                    ],
                  ),
                  Text(
                    '1:1 · LIVE',
                    style: monoStyle(
                      fontSize: 11,
                      color: Colors.white.withValues(alpha: 0.5),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Text(
                'SAP MM — Job Support',
                style: headingStyle(fontSize: 22, color: Colors.white),
              ),
              const SizedBox(height: 4),
              Text(
                'Consultant matched · Purchase order workflow',
                style: bodyStyle(
                  fontSize: 13.5,
                  color: Colors.white.withValues(alpha: 0.65),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 18),
                child: CustomPaint(
                  size: const Size(double.infinity, 1),
                  painter: _DashedLinePainter(
                    color: Colors.white.withValues(alpha: 0.25),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  _ClockColumn(zone: WorldZone.indiaIst, label: 'Hyderabad'),
                  _ClockColumn(zone: WorldZone.gulfGst, label: 'Dubai'),
                  _ClockColumn(zone: WorldZone.usEastern, label: 'New York'),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  const LiveDot(),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      'A consultant is online right now',
                      style: bodyStyle(
                        fontSize: 12.5,
                        color: Colors.white.withValues(alpha: 0.7),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ClockColumn extends StatelessWidget {
  final WorldZone zone;
  final String label;
  const _ClockColumn({required this.zone, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: monoStyle(
            fontSize: 10.5,
            color: Colors.white.withValues(alpha: 0.55),
            letterSpacing: 0.9,
          ),
        ),
        const SizedBox(height: 4),
        LiveClockText(
          zone: zone,
          style: monoStyle(fontSize: 19, color: AppColors.accentSoft),
        ),
      ],
    );
  }
}

class _DashedLinePainter extends CustomPainter {
  final Color color;
  const _DashedLinePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1;
    const dashWidth = 5.0;
    const dashGap = 4.0;
    double x = 0;
    while (x < size.width) {
      canvas.drawLine(Offset(x, 0), Offset(x + dashWidth, 0), paint);
      x += dashWidth + dashGap;
    }
  }

  @override
  bool shouldRepaint(covariant _DashedLinePainter oldDelegate) => false;
}
