import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'common.dart';

class ProcessSection extends StatelessWidget {
  const ProcessSection({super.key});

  static const _steps = [
    (
      '01',
      'Discovery call',
      "Tell us the module, tool, or project challenge you're facing.",
    ),
    (
      '02',
      'Consultant match',
      "We pair you with a senior consultant who's shipped this exact work before.",
    ),
    (
      '03',
      'Kickoff session',
      'First live session scheduled inside your working window, GCC or US.',
    ),
    (
      '04',
      'Ongoing support',
      'Hourly, monthly, or full AMS coverage — scaled to what you need.',
    ),
    (
      '05',
      'Review & scale',
      'Regular check-ins to adjust scope as your project or rollout evolves.',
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
              eyebrow: 'How It Works',
              title: 'From first call to ongoing coverage.',
            ),
            const SizedBox(height: 48),
            LayoutBuilder(
              builder: (context, constraints) {
                final cols = constraints.maxWidth < 640
                    ? 2
                    : constraints.maxWidth < 920
                    ? 3
                    : 5;
                const gap = 24.0;
                final itemWidth =
                    (constraints.maxWidth - gap * (cols - 1)) / cols;
                return Wrap(
                  spacing: gap,
                  runSpacing: 28,
                  children: [
                    for (final s in _steps)
                      SizedBox(
                        width: itemWidth,
                        child: _ProcessStep(num: s.$1, title: s.$2, desc: s.$3),
                      ),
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

class _ProcessStep extends StatelessWidget {
  final String num;
  final String title;
  final String desc;
  const _ProcessStep({
    required this.num,
    required this.title,
    required this.desc,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 16),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.accentBlue, width: 2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(num, style: monoStyle(fontSize: 12, color: AppColors.inkSoft)),
          const SizedBox(height: 8),
          Text(title, style: headingStyle(fontSize: 16.5)),
          const SizedBox(height: 6),
          Text(
            desc,
            style: bodyStyle(fontSize: 13.5, color: AppColors.inkSoft),
          ),
        ],
      ),
    );
  }
}
