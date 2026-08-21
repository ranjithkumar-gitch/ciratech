import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'common.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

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
            LayoutBuilder(
              builder: (context, constraints) {
                final isMobile = constraints.maxWidth < 920;
                const left = Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Eyebrow(text: 'About CIRA'),
                    _AboutHeading(),
                  ],
                );
                const right = _AboutCopy();
                if (isMobile) {
                  return const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [left, SizedBox(height: 36), right],
                  );
                }
                return const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: left),
                    SizedBox(width: 64),
                    Expanded(child: right),
                  ],
                );
              },
            ),
            const SizedBox(height: 48),
            const _StatGrid(),
          ],
        ),
      ),
    );
  }
}

class _AboutHeading extends StatelessWidget {
  const _AboutHeading();

  @override
  Widget build(BuildContext context) {
    return Text(
      'One team, two clocks, no gaps.',
      style: headingStyle(fontSize: 36),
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
          "CIRA Tech Systems was built for professionals and enterprises who operate across time zones — engineers taking on new SAP modules mid-project, teams rolling out S/4HANA across a Gulf headquarters and a US subsidiary, or a consultant who needs a second set of eyes at 11pm their time and 1:30pm ours.",
          style: bodyStyle(fontSize: 16, color: AppColors.inkSoft),
        ),
        const SizedBox(height: 16),
        Text(
          "We combine hands-on 1:1 job support with full SAP implementation and application management services, delivered by senior consultants who work the hours the GCC and US markets actually run on.",
          style: bodyStyle(fontSize: 16, color: AppColors.inkSoft),
        ),
      ],
    );
  }
}

class _StatGrid extends StatelessWidget {
  const _StatGrid();

  static const _stats = [
    ('24/7', 'Coverage across GCC & US hours'),
    ('20+', 'Technologies & SAP modules supported'),
    ('1:1', 'Sessions, not ticket queues'),
    ('2', 'Markets served end-to-end: GCC and US'),
  ];

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cols = constraints.maxWidth < 640 ? 1 : 2;
        return Container(
          decoration: const BoxDecoration(
            border: Border.fromBorderSide(BorderSide(color: AppColors.line)),
          ),
          child: Wrap(
            children: [
              for (final stat in _stats)
                Container(
                  width: constraints.maxWidth / cols,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: 26,
                  ),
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
                      Text(stat.$1, style: headingStyle(fontSize: 32)),
                      const SizedBox(height: 4),
                      Text(
                        stat.$2,
                        style: bodyStyle(
                          fontSize: 12.5,
                          color: AppColors.inkSoft,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
