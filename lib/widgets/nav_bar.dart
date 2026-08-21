import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'common.dart';

class NavBar extends StatefulWidget {
  final void Function(String) onNavigate;
  final String activeSection;
  const NavBar({
    super.key,
    required this.onNavigate,
    this.activeSection = 'home',
  });

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  bool _menuOpen = false;

  static const _links = [
    ('Home', 'home'),
    ('About', 'about'),
    ('Job Support', 'job-support'),
    ('SAP Services', 'sap'),
    ('Global Reach', 'reach'),
    ('Markets', 'industries'),
  ];

  void _go(String target) {
    setState(() => _menuOpen = false);
    widget.onNavigate(target);
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 920;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.bg,
        border: const Border(bottom: BorderSide(color: AppColors.line)),
        boxShadow: [
          BoxShadow(
            color: AppColors.navyDeep.withValues(alpha: 0.04),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          SectionWrap(
            padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 32),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  onTap: () => _go('home'),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const BrandMark(size: 44),
                      const SizedBox(width: 6),
                      Text(
                        'CIRA ',
                        style: headingStyle(
                          fontSize: 20,
                          weight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        'Tech Systems',
                        style: headingStyle(
                          fontSize: 20,
                          weight: FontWeight.w400,
                          color: AppColors.accentBlue,
                        ),
                      ),
                    ],
                  ),
                ),
                if (!isMobile)
                  Row(
                    children: [
                      for (final link in _links)
                        _NavLink(
                          label: link.$1,
                          target: link.$2,
                          active: widget.activeSection == link.$2,
                          onTap: _go,
                        ),
                      const SizedBox(width: 12),
                      PrimaryButton(
                        label: 'Book a Session',
                        onTap: () => _go('contact'),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 10,
                        ),
                      ),
                    ],
                  ),
                if (isMobile)
                  IconButton(
                    onPressed: () => setState(() => _menuOpen = !_menuOpen),
                    icon: Icon(
                      _menuOpen ? Icons.close : Icons.menu,
                      color: AppColors.navyDeep,
                    ),
                  ),
              ],
            ),
          ),
          if (isMobile && _menuOpen)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
              decoration: const BoxDecoration(
                color: AppColors.bg,
                border: Border(top: BorderSide(color: AppColors.line)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final link in _links)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: _NavLink(
                        label: link.$1,
                        target: link.$2,
                        active: widget.activeSection == link.$2,
                        onTap: _go,
                      ),
                    ),
                  const SizedBox(height: 8),
                  PrimaryButton(
                    label: 'Book a Session',
                    onTap: () => _go('contact'),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 10,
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

class _NavLink extends StatelessWidget {
  final String label;
  final String target;
  final bool active;
  final void Function(String) onTap;
  const _NavLink({
    required this.label,
    required this.target,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: InkWell(
        onTap: () => onTap(target),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 6),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: active ? AppColors.accentBlue : Colors.transparent,
                width: 2,
              ),
            ),
          ),
          child: Text(
            label,
            style: bodyStyle(
              fontSize: 13.5,
              weight: FontWeight.w500,
              color: active ? AppColors.navyDeep : AppColors.inkSoft,
            ),
          ),
        ),
      ),
    );
  }
}
