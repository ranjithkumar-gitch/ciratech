import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ExpertiseSection extends StatefulWidget {
  const ExpertiseSection({super.key});

  @override
  State<ExpertiseSection> createState() => _ExpertiseSectionState();
}

class _ExpertiseSectionState extends State<ExpertiseSection> {
  String _currentTab = 'ai';

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 56, horizontal: 24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              const _SectionHeader(
                tag: 'OUR STACK',
                title: 'Technology Expertise',
                desc:
                    'Deep specialization across the modern AI, mobile, backend, and cloud ecosystem.',
              ),
              const SizedBox(height: 24),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 10,
                runSpacing: 10,
                children: [
                  _TabButton(
                    label: 'Artificial Intelligence',
                    value: 'ai',
                    selected: _currentTab == 'ai',
                    onTap: () => setState(() => _currentTab = 'ai'),
                  ),
                  _TabButton(
                    label: 'Flutter and Mobile',
                    value: 'flutter',
                    selected: _currentTab == 'flutter',
                    onTap: () => setState(() => _currentTab = 'flutter'),
                  ),
                  _TabButton(
                    label: 'Backend and Cloud',
                    value: 'backend',
                    selected: _currentTab == 'backend',
                    onTap: () => setState(() => _currentTab = 'backend'),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                child: _buildTechGrid(
                  key: ValueKey(_currentTab),
                  items: _currentTab == 'ai'
                      ? [
                          ['LangChain', Icons.language_rounded],
                          ['OpenAI and GPT', Icons.flash_on_rounded],
                          ['TensorFlow', Icons.memory_rounded],
                          ['PyTorch', Icons.local_fire_department_rounded],
                          ['Hugging Face', Icons.face_rounded],
                          ['Vector Databases', Icons.storage_rounded],
                          ['Computer Vision', Icons.photo_camera_rounded],
                          ['NLP and NLU', Icons.record_voice_over_rounded],
                        ]
                      : _currentTab == 'flutter'
                      ? [
                          ['Flutter SDK', Icons.phone_android_rounded],
                          ['Dart', Icons.code_rounded],
                          ['Firebase', Icons.cloud_rounded],
                          ['GetX and Riverpod', Icons.layers_rounded],
                          ['BLoC Pattern', Icons.bolt_rounded],
                          ['REST and GraphQL', Icons.sync_rounded],
                          ['Flutter Web', Icons.web_rounded],
                          ['Supabase', Icons.storage_rounded],
                        ]
                      : [
                          ['AWS', Icons.cloud_done_rounded],
                          ['FastAPI', Icons.speed_rounded],
                          ['Node.js', Icons.developer_mode_rounded],
                          ['PostgreSQL', Icons.storage_rounded],
                          ['MongoDB', Icons.storage_rounded],
                          ['Docker and K8s', Icons.dns_rounded],
                          ['Redis', Icons.memory_rounded],
                          ['CI CD Pipelines', Icons.build_rounded],
                        ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTechGrid({
    required List<List<dynamic>> items,
    required Key key,
  }) {
    return Wrap(
      key: key,
      spacing: 16,
      runSpacing: 16,
      children: items
          .map((pair) => _TechItem(label: pair[0], icon: pair[1]))
          .toList(),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String tag;
  final String title;
  final String desc;
  const _SectionHeader({
    required this.tag,
    required this.title,
    required this.desc,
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
            fontWeight: FontWeight.w800,
            letterSpacing: 1.2,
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

class _TabButton extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final String value;
  const _TabButton({
    required this.label,
    required this.selected,
    required this.onTap,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      decoration: BoxDecoration(
        color: selected
            ? const Color(0xFF0F4C81)
            : const Color(0xFF0F4C81).withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(999),
      ),
      child: TextButton(
        onPressed: onTap,
        style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.manrope(
            color: selected ? Colors.white : const Color(0xFF35506A),
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class _TechItem extends StatelessWidget {
  final String label;
  final IconData icon;
  const _TechItem({required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 170,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Theme.of(context).primaryColor.withValues(alpha: 0.12),
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF132238).withValues(alpha: 0.08),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 30, color: Theme.of(context).primaryColor),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: GoogleFonts.manrope(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF314A64),
            ),
          ),
        ],
      ),
    );
  }
}
