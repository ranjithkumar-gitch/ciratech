import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'common.dart';

class ServicesSection extends StatelessWidget {
  final GlobalKey jobSupportKey;
  final GlobalKey sapKey;
  const ServicesSection({
    super.key,
    required this.jobSupportKey,
    required this.sapKey,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.bg,
        border: Border(top: BorderSide(color: AppColors.line)),
      ),
      child: Column(
        children: [
          SectionWrap(
            padding: const EdgeInsets.fromLTRB(32, 96, 32, 52),
            child: const SectionHead(
              eyebrow: 'What We Do',
              title: 'Two services. One standard of support.',
              paragraph:
                  "Whether you're an individual navigating a live project, or an enterprise running SAP across borders, you get the same thing: a senior consultant, matched to your problem, on your schedule.",
            ),
          ),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: kMaxContentWidth),
              child: Container(
                decoration: const BoxDecoration(
                  border: Border.fromBorderSide(
                    BorderSide(color: AppColors.line),
                  ),
                ),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final isMobile = constraints.maxWidth < 920;
                    final job = Container(
                      key: jobSupportKey,
                      child: _ServicePanel(
                        tag: 'For Professionals',
                        title: 'Job Support',
                        desc:
                            'Real-time, 1-on-1 remote support for working professionals and new hires facing live project challenges — across multiple domains and tools.',
                        tags: const [
                          'Java',
                          'Python',
                          'AWS',
                          'Azure',
                          'DevOps',
                          'Salesforce',
                          'SAP',
                          'Power BI',
                        ],
                        checklist: const [
                          '1-on-1 support from senior consultants, not a chatbot or ticket queue',
                          'Help with deliverables, code reviews, debugging, and design decisions',
                          'Timings aligned to US and GCC working hours',
                          'Hourly or monthly plans, confidential and flexible',
                        ],
                        cta: 'Get matched with a consultant',
                        showBorder: !isMobile,
                      ),
                    );
                    final sap = Container(
                      key: sapKey,
                      child: _ServicePanel(
                        tag: 'For Enterprises',
                        title: 'SAP Support & Implementation',
                        desc:
                            'End-to-end SAP delivery — from greenfield implementation to ECC-to-S/4HANA migration to ongoing application management support.',
                        tags: const [
                          'S/4HANA',
                          'FICO',
                          'MM',
                          'SD',
                          'ABAP',
                          'BASIS',
                          'Fiori',
                          'AMS',
                        ],
                        checklist: const [
                          'Implementation and rollout across GCC and US entities',
                          'ECC to S/4HANA migration and upgrade planning',
                          'Functional & technical consulting by module',
                          'Ongoing AMS support, on-call SAP job support for your team',
                        ],
                        cta: 'Scope your SAP engagement',
                        showBorder: false,
                      ),
                    );
                    if (isMobile) {
                      return Column(children: [job, sap]);
                    }
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: job),
                        Expanded(child: sap),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ServicePanel extends StatelessWidget {
  final String tag;
  final String title;
  final String desc;
  final List<String> tags;
  final List<String> checklist;
  final String cta;
  final bool showBorder;
  const _ServicePanel({
    required this.tag,
    required this.title,
    required this.desc,
    required this.tags,
    required this.checklist,
    required this.cta,
    required this.showBorder,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(40, 44, 40, 44),
      decoration: BoxDecoration(
        color: AppColors.panel,
        border: showBorder
            ? const Border(right: BorderSide(color: AppColors.line))
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            tag.toUpperCase(),
            style: monoStyle(
              fontSize: 11,
              color: AppColors.accentCyan,
              letterSpacing: 1.1,
            ),
          ),
          const SizedBox(height: 10),
          Text(title, style: headingStyle(fontSize: 25)),
          const SizedBox(height: 10),
          Text(desc, style: bodyStyle(fontSize: 15, color: AppColors.inkSoft)),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 18),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [for (final t in tags) Chip2(label: t)],
            ),
          ),
          for (final item in checklist)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '✓ ',
                    style: bodyStyle(
                      fontSize: 14.5,
                      weight: FontWeight.w700,
                      color: AppColors.accentBlue,
                    ),
                  ),
                  Expanded(child: Text(item, style: bodyStyle(fontSize: 14.5))),
                ],
              ),
            ),
          const SizedBox(height: 14),
          InkWell(
            onTap: () {},
            child: Container(
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: AppColors.accentBlue)),
              ),
              padding: const EdgeInsets.only(bottom: 2),
              child: Text(
                '$cta →',
                style: bodyStyle(
                  fontSize: 13.5,
                  weight: FontWeight.w600,
                  color: AppColors.navyDeep,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
