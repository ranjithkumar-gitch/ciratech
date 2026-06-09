import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFF2F7FC), Color(0xFFF6FAFD)],
        ),
      ),
      padding: const EdgeInsets.symmetric(vertical: 56, horizontal: 24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1220),
          child: Column(
            children: [
              const _SectionHeader(
                tag: 'WHAT WE DO',
                title: 'Our Core Services',
                desc:
                    'From strategy to execution, we provide comprehensive technology services tailored to your business needs.',
                dark: false,
              ),
              const SizedBox(height: 30),
              Wrap(
                spacing: 18,
                runSpacing: 18,
                children: const [
                  ServiceCard(
                    icon: Icons.bolt_rounded,
                    title: 'AI Development Consulting',
                    badge: 'Most Popular',
                    description:
                        'We design and implement AI-powered solutions from copilots and recommendation engines to computer vision and predictive analytics.',
                    items: [
                      'LLM Integration and Fine-tuning',
                      'AI Product Strategy and Roadmapping',
                      'MLOps and Model Deployment',
                      'RAG Pipelines and Vector Databases',
                    ],
                  ),
                  ServiceCard(
                    icon: Icons.phone_android_rounded,
                    title: 'Flutter Development',
                    description:
                        'High-performance cross-platform apps built with Flutter and Dart from MVP launches to enterprise-grade digital products.',
                    items: [
                      'iOS and Android App Development',
                      'Flutter Web and Desktop Apps',
                      'State Management and Architecture',
                      'Firebase and Backend Integration',
                    ],
                  ),
                  ServiceCard(
                    icon: Icons.settings_suggest_rounded,
                    title: 'On-Job Support',
                    description:
                        'Embedded technical experts who work with your in-house teams to accelerate delivery and upskill engineers.',
                    items: [
                      'Dedicated Senior Developer Support',
                      'Code Review and Architecture Audits',
                      'Sprint-based Pair Programming',
                      'Technical Mentorship Programs',
                    ],
                  ),
                  ServiceCard(
                    icon: Icons.groups_rounded,
                    title: 'Staffing Solutions',
                    description:
                        'A curated pool of pre-vetted AI and Flutter specialists to join your team on contract or permanent roles.',
                    items: [
                      'Contract and Permanent Staffing',
                      'AI ML Engineers and Data Scientists',
                      'Flutter and Dart Developers',
                      'Technical Screening and Vetting',
                    ],
                  ),
                  ServiceCard(
                    icon: Icons.cloud_done_rounded,
                    title: 'Cloud and DevOps',
                    description:
                        'Scalable cloud infrastructure and CI/CD pipelines that keep your AI models and app backends reliable at any scale.',
                    items: [
                      'AWS, GCP, and Azure Setup',
                      'Docker and Kubernetes Deployment',
                      'CI CD Pipeline Automation',
                      'Monitoring and Observability',
                    ],
                  ),
                  ServiceCard(
                    icon: Icons.transform_rounded,
                    title: 'Digital Transformation',
                    description:
                        'Modernization consulting for legacy systems, process automation, and AI adoption across business operations.',
                    items: [
                      'Legacy System Modernization',
                      'Process Automation with AI',
                      'API Design and Microservices',
                      'Technology Roadmap Planning',
                    ],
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

class _SectionHeader extends StatelessWidget {
  final String tag;
  final String title;
  final String desc;
  final bool dark;
  const _SectionHeader({
    required this.tag,
    required this.title,
    required this.desc,
    required this.dark,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          tag,
          style: GoogleFonts.manrope(
            fontSize: 12,
            color: const Color(0xFF607489),
            letterSpacing: 1.2,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          title,
          textAlign: TextAlign.center,
          style: GoogleFonts.spaceGrotesk(
            fontSize: 36,
            fontWeight: FontWeight.w700,
            color: const Color(0xFF0F2037),
          ),
        ),
        const SizedBox(height: 10),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: Text(
            desc,
            textAlign: TextAlign.center,
            style: GoogleFonts.manrope(
              fontSize: 16,
              height: 1.7,
              color: const Color(0xFF3D516A),
            ),
          ),
        ),
      ],
    );
  }
}

class ServiceCard extends StatefulWidget {
  final IconData icon;
  final String title;
  final String? badge;
  final String description;
  final List<String> items;

  const ServiceCard({
    required this.icon,
    required this.title,
    this.badge,
    required this.description,
    required this.items,
    super.key,
  });

  @override
  State<ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<ServiceCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        transform: Matrix4.diagonal3Values(
          _hover ? 1.015 : 1.0,
          _hover ? 1.015 : 1.0,
          1.0,
        ),
        width: 384,
        constraints: const BoxConstraints(minHeight: 340),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.95),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Theme.of(context).primaryColor.withValues(alpha: 0.12),
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(
                0xFF12253B,
              ).withValues(alpha: _hover ? 0.14 : 0.08),
              blurRadius: _hover ? 28 : 18,
              offset: Offset(0, _hover ? 14 : 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.badge != null)
              Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 6,
                  horizontal: 10,
                ),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF0F4C81), Color(0xFF0AA6A6)],
                  ),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  widget.badge!,
                  style: GoogleFonts.manrope(
                    fontSize: 12,
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            const SizedBox(height: 8),
            Icon(widget.icon, size: 38, color: Theme.of(context).primaryColor),
            const SizedBox(height: 12),
            Text(
              widget.title,
              style: GoogleFonts.spaceGrotesk(
                fontSize: 23,
                color: const Color(0xFF0F2038),
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              widget.description,
              style: GoogleFonts.manrope(
                fontSize: 14,
                height: 1.65,
                color: const Color(0xFF3E536D),
              ),
            ),
            const SizedBox(height: 12),
            ...widget.items.map(
              (i) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 18,
                      alignment: Alignment.topCenter,
                      child: const Icon(
                        Icons.check_circle_rounded,
                        size: 14,
                        color: Color(0xFF0F4C81),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        i,
                        style: GoogleFonts.manrope(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF324861),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () {},
              style: TextButton.styleFrom(
                foregroundColor: Theme.of(context).primaryColor,
                padding: EdgeInsets.zero,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Text('Get Started'),
                  SizedBox(width: 6),
                  Icon(Icons.arrow_forward_rounded, size: 16),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
