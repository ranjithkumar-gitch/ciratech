import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../utils/web_launch.dart';
import 'common.dart';

const _linkedInUrl =
    'https://www.linkedin.com/company/cira-tech-systems-opc-private-limited/';
const _contactEmail = 'rajesh.p@ciratechsystem.com';
final _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  String _need = 'Job Support';
  String _region = 'GCC — UAE';

  static const _needs = [
    'Job Support',
    'SAP Implementation',
    'SAP AMS / Support',
    'Something else',
  ];
  static const _regions = [
    'GCC — UAE',
    'GCC — Saudi Arabia',
    'GCC — Qatar / Other',
    'United States',
    'Other',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.panelAlt,
      child: SectionWrap(
        padding: const EdgeInsets.symmetric(vertical: 96, horizontal: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHead(
              eyebrow: 'Get In Touch',
              title: 'Book a session, or scope an SAP engagement.',
            ),
            const SizedBox(height: 48),
            LayoutBuilder(
              builder: (context, constraints) {
                final isMobile = constraints.maxWidth < 920;
                const info = _ContactInfo();
                final form = _ContactForm(
                  need: _need,
                  region: _region,
                  needs: _needs,
                  regions: _regions,
                  onNeedChanged: (v) => setState(() => _need = v),
                  onRegionChanged: (v) => setState(() => _region = v),
                );
                if (isMobile) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [info, const SizedBox(height: 32), form],
                  );
                }
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 85, child: info),
                    const SizedBox(width: 56),
                    Expanded(flex: 115, child: form),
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

class _ContactInfo extends StatelessWidget {
  const _ContactInfo();

  static const _rows = [
    ('Email', _contactEmail, null),
    ('IST Line', '+91 9989714488', null),

    // ('GCC Line', '[+971 phone number]', null),
    // ('US Line', '[+1 phone number]', null),
    ('Response Time', 'Same working day, GCC and US hours', null),
    ('LinkedIn', 'CIRA Tech Systems', _linkedInUrl),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final r in _rows)
          Padding(
            padding: const EdgeInsets.only(bottom: 26),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  r.$1.toUpperCase(),
                  style: monoStyle(
                    fontSize: 11,
                    color: AppColors.accentCyan,
                    letterSpacing: 0.9,
                  ),
                ),
                const SizedBox(height: 6),
                if (r.$3 != null)
                  InkWell(
                    onTap: () => openExternalLink(Uri.parse(r.$3!)),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const LinkedInIcon(size: 16),
                        const SizedBox(width: 8),
                        Text(
                          r.$2,
                          style: bodyStyle(
                            fontSize: 15.5,
                            weight: FontWeight.w600,
                            color: AppColors.accentBlue,
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  Text(r.$2, style: bodyStyle(fontSize: 15.5)),
              ],
            ),
          ),
      ],
    );
  }
}

class _ContactForm extends StatefulWidget {
  final String need;
  final String region;
  final List<String> needs;
  final List<String> regions;
  final ValueChanged<String> onNeedChanged;
  final ValueChanged<String> onRegionChanged;
  const _ContactForm({
    required this.need,
    required this.region,
    required this.needs,
    required this.regions,
    required this.onNeedChanged,
    required this.onRegionChanged,
  });

  @override
  State<_ContactForm> createState() => _ContactFormState();
}

class _ContactFormState extends State<_ContactForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final subject = 'CIRA enquiry — ${widget.need}';
    final body =
        'Name: ${_nameController.text}\n'
        'Email: ${_emailController.text}\n'
        'Looking for: ${widget.need}\n'
        'Region: ${widget.region}\n\n'
        '${_messageController.text}';

    final uri = Uri(
      scheme: 'mailto',
      path: _contactEmail,
      query:
          'subject=${Uri.encodeComponent(subject)}&body=${Uri.encodeComponent(body)}',
    );

    final opened = await openMailto(uri);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          opened
              ? 'Opening your email app with this request pre-filled…'
              : "Couldn't open an email app — please email $_contactEmail directly.",
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppColors.panel,
        border: Border.all(color: AppColors.line),
        boxShadow: [
          BoxShadow(
            color: AppColors.navyDeep.withValues(alpha: 0.06),
            blurRadius: 30,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LayoutBuilder(
              builder: (context, constraints) {
                final stack = constraints.maxWidth < 480;
                final name = _Field(
                  label: 'Full name',
                  hint: 'Your name',
                  controller: _nameController,
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Required' : null,
                );
                final email = _Field(
                  label: 'Email',
                  hint: 'you@company.com',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) return 'Required';
                    if (!_emailPattern.hasMatch(v.trim())) {
                      return 'Enter a valid email';
                    }
                    return null;
                  },
                );
                return stack
                    ? Column(
                        children: [name, const SizedBox(height: 16), email],
                      )
                    : Row(
                        children: [
                          Expanded(child: name),
                          const SizedBox(width: 16),
                          Expanded(child: email),
                        ],
                      );
              },
            ),
            const SizedBox(height: 16),
            LayoutBuilder(
              builder: (context, constraints) {
                final stack = constraints.maxWidth < 480;
                final needField = _DropdownField(
                  label: "I'm looking for",
                  value: widget.need,
                  options: widget.needs,
                  onChanged: widget.onNeedChanged,
                );
                final regionField = _DropdownField(
                  label: 'My region',
                  value: widget.region,
                  options: widget.regions,
                  onChanged: widget.onRegionChanged,
                );
                return stack
                    ? Column(
                        children: [
                          needField,
                          const SizedBox(height: 16),
                          regionField,
                        ],
                      )
                    : Row(
                        children: [
                          Expanded(child: needField),
                          const SizedBox(width: 16),
                          Expanded(child: regionField),
                        ],
                      );
              },
            ),
            const SizedBox(height: 16),
            _Field(
              label: 'What do you need help with?',
              hint: 'Module, technology, or project details',
              maxLines: 4,
              controller: _messageController,
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Required' : null,
            ),
            const SizedBox(height: 22),
            Wrap(
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 16,
              runSpacing: 10,
              children: [
                PrimaryButton(label: 'Send Request', onTap: _submit),
                // Text(
                //   'Opens your email app with this pre-filled, ready to send.',
                //   style: bodyStyle(fontSize: 12, color: AppColors.inkSoft),
                // ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Field extends StatelessWidget {
  final String label;
  final String hint;
  final int maxLines;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  const _Field({
    required this.label,
    required this.hint,
    this.maxLines = 1,
    this.controller,
    this.keyboardType,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: bodyStyle(
            fontSize: 12.5,
            weight: FontWeight.w600,
            color: AppColors.inkSoft,
          ),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          validator: validator,
          maxLines: maxLines,
          style: bodyStyle(fontSize: 14.5),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: bodyStyle(
              fontSize: 14.5,
              color: AppColors.inkSoft.withValues(alpha: 0.6),
            ),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 11,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(3),
              borderSide: const BorderSide(color: AppColors.line),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(3),
              borderSide: const BorderSide(color: AppColors.line),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(3),
              borderSide: const BorderSide(
                color: AppColors.accentBlue,
                width: 2,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _DropdownField extends StatelessWidget {
  final String label;
  final String value;
  final List<String> options;
  final ValueChanged<String> onChanged;
  const _DropdownField({
    required this.label,
    required this.value,
    required this.options,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: bodyStyle(
            fontSize: 12.5,
            weight: FontWeight.w600,
            color: AppColors.inkSoft,
          ),
        ),
        const SizedBox(height: 6),
        DropdownButtonFormField<String>(
          initialValue: value,
          style: bodyStyle(fontSize: 14.5, color: AppColors.ink),
          dropdownColor: AppColors.panel,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 11,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(3),
              borderSide: const BorderSide(color: AppColors.line),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(3),
              borderSide: const BorderSide(color: AppColors.line),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(3),
              borderSide: const BorderSide(
                color: AppColors.accentBlue,
                width: 2,
              ),
            ),
          ),
          items: [
            for (final o in options) DropdownMenuItem(value: o, child: Text(o)),
          ],
          onChanged: (v) {
            if (v != null) onChanged(v);
          },
        ),
      ],
    );
  }
}
