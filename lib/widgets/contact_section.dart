import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFF4F8FD), Color(0xFFF8FBFE)],
        ),
      ),
      padding: const EdgeInsets.symmetric(vertical: 56, horizontal: 24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              Text(
                'LET\'S BUILD TOGETHER',
                style: GoogleFonts.manrope(
                  fontSize: 12,
                  color: const Color(0xFF607489),
                  letterSpacing: 1.2,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Plan Your Next Release With Us',
                textAlign: TextAlign.center,
                style: GoogleFonts.spaceGrotesk(
                  fontSize: 36,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF0F2037),
                ),
              ),
              const SizedBox(height: 28),
              LayoutBuilder(
                builder: (context, constraints) {
                  final isNarrow = constraints.maxWidth < 860;
                  return isNarrow
                      ? Column(
                          children: const [
                            _ContactInfo(),
                            SizedBox(height: 20),
                            _ContactForm(),
                          ],
                        )
                      : const Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: _ContactInfo()),
                            SizedBox(width: 20),
                            Expanded(child: _ContactForm()),
                          ],
                        );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ContactInfo extends StatelessWidget {
  const _ContactInfo();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Theme.of(context).primaryColor.withValues(alpha: 0.12),
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF132238).withValues(alpha: 0.08),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _infoItem(
            context,
            Icons.location_on_rounded,
            'Location',
            'Hyderabad, Telangana, India',
          ),
          _infoItem(
            context,
            Icons.email_rounded,
            'Email',
            'rajesh@ciratechsystems.com',
          ),
          _infoItem(context, Icons.phone_rounded, 'Phone', '+91 99897 14488'),
          _infoItem(
            context,
            Icons.access_time_rounded,
            'Working Hours',
            'Mon-Fri, 9 AM - 7 PM IST',
          ),
          const SizedBox(height: 14),
          Row(
            children: const [
              _SocialButton(icon: Icons.business, bg: Color(0xFF0A66C2)),
              SizedBox(width: 10),
              _SocialButton(
                icon: Icons.alternate_email_rounded,
                bg: Color(0xFF1D9BF0),
              ),
              SizedBox(width: 10),
              _SocialButton(icon: Icons.code_rounded, bg: Color(0xFF111827)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _infoItem(
    BuildContext context,
    IconData icon,
    String label,
    String value,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(10),
            ),
            alignment: Alignment.center,
            child: Icon(icon, size: 18, color: Theme.of(context).primaryColor),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.manrope(
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF1E334C),
                  ),
                ),
                Text(
                  value,
                  style: GoogleFonts.manrope(
                    color: const Color(0xFF4D627A),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  final IconData icon;
  final Color bg;

  const _SocialButton({required this.icon, required this.bg});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
      alignment: Alignment.center,
      child: Icon(icon, color: Colors.white, size: 17),
    );
  }
}

class _ContactForm extends StatefulWidget {
  const _ContactForm();

  @override
  _ContactFormState createState() => _ContactFormState();
}

class _ContactFormState extends State<_ContactForm> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Theme.of(context).primaryColor.withValues(alpha: 0.12),
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF132238).withValues(alpha: 0.08),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            LayoutBuilder(
              builder: (context, constraints) {
                final isNarrow = constraints.maxWidth < 420;
                return isNarrow
                    ? Column(
                        children: [
                          _buildTextField('Full Name'),
                          const SizedBox(height: 12),
                          _buildTextField(
                            'Email Address',
                            type: TextInputType.emailAddress,
                          ),
                        ],
                      )
                    : Row(
                        children: [
                          Expanded(child: _buildTextField('Full Name')),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _buildTextField(
                              'Email Address',
                              type: TextInputType.emailAddress,
                            ),
                          ),
                        ],
                      );
              },
            ),
            const SizedBox(height: 12),
            _buildDropdown(),
            const SizedBox(height: 12),
            _buildTextArea(),
            const SizedBox(height: 14),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Theme.of(context).primaryColor,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 52),
                textStyle: GoogleFonts.manrope(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              onPressed: () {},
              icon: const Icon(Icons.send_rounded),
              label: const Text('Send Message'),
            ),
            const SizedBox(height: 8),
            Text(
              'Your information is secure and will never be shared.',
              style: GoogleFonts.manrope(
                fontSize: 12,
                color: const Color(0xFF6B7F95),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(
    String label, {
    TextInputType type = TextInputType.text,
  }) {
    IconData icon;
    switch (label) {
      case 'Full Name':
        icon = Icons.person_rounded;
        break;
      case 'Email Address':
        icon = Icons.email_rounded;
        break;
      default:
        icon = Icons.input_rounded;
    }
    return TextFormField(
      keyboardType: type,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Theme.of(context).primaryColor.withValues(alpha: 0.18),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Theme.of(context).primaryColor),
        ),
        prefixIcon: Icon(icon),
      ),
      validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
    );
  }

  Widget _buildDropdown() {
    return DropdownButtonFormField<String>(
      decoration: InputDecoration(
        labelText: 'Service Interested In',
        border: const OutlineInputBorder(),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Theme.of(context).primaryColor.withValues(alpha: 0.18),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Theme.of(context).primaryColor),
        ),
        prefixIcon: const Icon(Icons.list_rounded),
      ),
      items: [
        'AI Development Consulting',
        'Flutter Development',
        'On-Job Support',
        'Staffing Solutions',
        'Cloud and DevOps',
        'Digital Transformation',
      ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
      onChanged: (v) {},
    );
  }

  Widget _buildTextArea() {
    return TextFormField(
      maxLines: 5,
      decoration: InputDecoration(
        labelText: 'Tell Us About Your Project',
        border: const OutlineInputBorder(),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Theme.of(context).primaryColor.withValues(alpha: 0.18),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Theme.of(context).primaryColor),
        ),
      ),
    );
  }
}
