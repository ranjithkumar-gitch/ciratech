import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../utils/web_launch.dart';
import 'common.dart';

const _linkedInUrl =
    'https://www.linkedin.com/company/cira-tech-systems-opc-private-limited/';

class Footer extends StatelessWidget {
  final void Function(String) onNavigate;
  const Footer({super.key, required this.onNavigate});

  static const _links = [
    ('About', 'about'),
    ('Job Support', 'job-support'),
    ('SAP Services', 'sap'),
    ('Markets', 'industries'),
    ('Contact', 'contact'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.bg,
        border: Border(top: BorderSide(color: AppColors.line)),
      ),
      child: SectionWrap(
        padding: const EdgeInsets.fromLTRB(32, 48, 32, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 24,
              runSpacing: 24,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const BrandMark(size: 40),
                    const SizedBox(width: 3),
                    Text(
                      'CIRA Tech Systems Ltd',
                      style: headingStyle(fontSize: 17),
                    ),
                  ],
                ),
                Wrap(
                  spacing: 28,
                  runSpacing: 10,
                  children: [
                    for (final l in _links)
                      InkWell(
                        onTap: () => onNavigate(l.$2),
                        child: Text(
                          l.$1,
                          style: bodyStyle(
                            fontSize: 13.5,
                            color: AppColors.inkSoft,
                          ),
                        ),
                      ),
                    InkWell(
                      onTap: () => openExternalLink(Uri.parse(_linkedInUrl)),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const LinkedInIcon(
                            size: 14,
                            color: AppColors.inkSoft,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'LinkedIn',
                            style: bodyStyle(
                              fontSize: 13.5,
                              color: AppColors.inkSoft,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 36),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              spacing: 10,
              runSpacing: 10,
              children: [
                Text(
                  '© 2026 CIRA Tech Systems Ltd.',
                  style: bodyStyle(fontSize: 12.5, color: AppColors.inkSoft),
                ),
                // Text(
                //   'GCC · US · Remote',
                //   style: monoStyle(
                //     fontSize: 12.5,
                //     color: AppColors.inkSoft,
                //     letterSpacing: 0,
                //   ),
                // ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
