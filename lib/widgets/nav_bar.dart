import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class NavBar extends StatefulWidget {
  final void Function(String) onNavigate;
  const NavBar({super.key, required this.onNavigate});

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  bool _menuOpen = false;

  void _toggleMenu() {
    setState(() {
      _menuOpen = !_menuOpen;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 768;

    List<Widget> links = [
      _NavLink(label: 'About', target: 'about', onTap: widget.onNavigate),
      _NavLink(label: 'Services', target: 'services', onTap: widget.onNavigate),
      _NavLink(
        label: 'Expertise',
        target: 'expertise',
        onTap: widget.onNavigate,
      ),
      _NavLink(label: 'Why Us', target: 'why-us', onTap: widget.onNavigate),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: theme.colorScheme.primary,
            foregroundColor: Colors.white,
            elevation: 0,
          ),
          onPressed: () {
            if (isMobile) {
              setState(() {
                _menuOpen = false;
              });
            }
            widget.onNavigate('contact');
          },
          child: const Text('Contact Us'),
        ),
      ),
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 1200),
        margin: const EdgeInsets.symmetric(horizontal: 8),
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.88),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white.withValues(alpha: 0.9)),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF102542).withValues(alpha: 0.10),
              blurRadius: 24,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _Logo(onTap: () => widget.onNavigate('home')),
                if (!isMobile) Row(children: links),
                if (isMobile)
                  IconButton(
                    style: IconButton.styleFrom(
                      backgroundColor: theme.colorScheme.primary.withValues(
                        alpha: 0.08,
                      ),
                    ),
                    icon: AnimatedIcon(
                      icon: AnimatedIcons.menu_close,
                      progress: _menuOpen
                          ? const AlwaysStoppedAnimation(1)
                          : const AlwaysStoppedAnimation(0),
                      color: theme.colorScheme.primary,
                    ),
                    onPressed: _toggleMenu,
                  ),
              ],
            ),
            AnimatedCrossFade(
              duration: const Duration(milliseconds: 220),
              firstChild: const SizedBox.shrink(),
              secondChild: Container(
                width: double.infinity,
                margin: const EdgeInsets.only(top: 12),
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: theme.colorScheme.primary.withValues(alpha: 0.12),
                  ),
                ),
                child: Column(
                  children: links
                      .map(
                        (w) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: w,
                        ),
                      )
                      .toList(),
                ),
              ),
              crossFadeState: isMobile && _menuOpen
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
            ),
          ],
        ),
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  final VoidCallback onTap;

  const _Logo({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: const Color(0xFFEAF2FB),
              border: Border.all(
                color: const Color(0xFF0F4C81).withValues(alpha: 0.16),
              ),
            ),
            clipBehavior: Clip.antiAlias,
            child: Padding(
              padding: const EdgeInsets.all(4),
              child: Image.asset(
                'assets/cira.png',
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => const Center(
                  child: Icon(Icons.broken_image_outlined, size: 18),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Text(
            'CIRA',
            style: GoogleFonts.manrope(
              fontSize: 20,
              letterSpacing: 0.2,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF132238),
            ),
          ),
          Text(
            ' Tech',
            style: GoogleFonts.manrope(
              fontSize: 20,
              letterSpacing: 0.2,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF0F4C81),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavLink extends StatelessWidget {
  final String label;
  final String target;
  final void Function(String) onTap;
  const _NavLink({
    required this.label,
    required this.target,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return TextButton(
      onPressed: () {
        onTap(target);
      },
      style: TextButton.styleFrom(
        foregroundColor: theme.colorScheme.primary,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      ),
      child: Text(
        label,
        style: GoogleFonts.manrope(
          color: const Color(0xFF24384F),
          fontWeight: FontWeight.w600,
          fontSize: 14.5,
        ),
      ),
    );
  }
}
