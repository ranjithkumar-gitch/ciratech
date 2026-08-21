import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';

const double kMaxContentWidth = 1180;

const _linkedInSvg = '''
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
  <path d="M20.447 20.452h-3.554v-5.569c0-1.328-.027-3.037-1.852-3.037-1.853 0-2.136 1.445-2.136 2.939v5.667H9.351V9h3.414v1.561h.046c.477-.9 1.637-1.85 3.37-1.85 3.601 0 4.267 2.37 4.267 5.455v6.286zM5.337 7.433c-1.144 0-2.063-.926-2.063-2.065 0-1.138.92-2.063 2.063-2.063 1.14 0 2.064.925 2.064 2.063 0 1.139-.925 2.065-2.064 2.065zm1.782 13.019H3.555V9h3.564v11.452zM22.225 0H1.771C.792 0 0 .774 0 1.729v20.542C0 23.227.792 24 1.771 24h20.451C23.2 24 24 23.227 24 22.271V1.729C24 .774 23.2 0 22.222 0h.003z"/>
</svg>
''';

/// The LinkedIn glyph, tinted to match surrounding text/link color.
class LinkedInIcon extends StatelessWidget {
  final double size;
  final Color color;
  const LinkedInIcon({
    super.key,
    this.size = 16,
    this.color = AppColors.accentBlue,
  });

  @override
  Widget build(BuildContext context) {
    return SvgPicture.string(
      _linkedInSvg,
      width: size,
      height: size,
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
    );
  }
}

TextStyle headingStyle({
  required double fontSize,
  Color color = AppColors.navyDeep,
  FontWeight weight = FontWeight.w600,
  double? height,
}) {
  return GoogleFonts.fraunces(
    fontSize: fontSize,
    color: color,
    fontWeight: weight,
    letterSpacing: -0.3,
    height: height,
  );
}

TextStyle bodyStyle({
  double fontSize = 16,
  Color color = AppColors.ink,
  FontWeight weight = FontWeight.w400,
  double height = 1.6,
}) {
  return GoogleFonts.ibmPlexSans(
    fontSize: fontSize,
    color: color,
    fontWeight: weight,
    height: height,
  );
}

TextStyle monoStyle({
  double fontSize = 12,
  Color color = AppColors.accentCyan,
  FontWeight weight = FontWeight.w400,
  double letterSpacing = 0.14 * 12,
}) {
  return GoogleFonts.ibmPlexMono(
    fontSize: fontSize,
    color: color,
    fontWeight: weight,
    letterSpacing: letterSpacing,
  );
}

/// The CIRA logo mark, loaded from `assets/cira.png`.
class BrandMark extends StatelessWidget {
  final double size;
  const BrandMark({super.key, this.size = 30});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/cira.png',
      width: size,
      height: size,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) => Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.navyDeep, width: 1.5),
        ),
        child: Text(
          'C',
          style: GoogleFonts.ibmPlexMono(
            fontSize: size * 0.37,
            color: AppColors.navyDeep,
          ),
        ),
      ),
    );
  }
}

/// Uppercase mono eyebrow label with the leading dash, matching `.eyebrow`.
class Eyebrow extends StatelessWidget {
  final String text;
  final Color color;
  const Eyebrow({
    super.key,
    required this.text,
    this.color = AppColors.accentCyan,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(width: 22, height: 1, color: AppColors.accentBlue),
          const SizedBox(width: 10),
          Text(
            text.toUpperCase(),
            style: monoStyle(fontSize: 12, color: color, letterSpacing: 1.7),
          ),
        ],
      ),
    );
  }
}

/// Eyebrow + heading (+ optional supporting paragraph), matching `.sec-head`.
class SectionHead extends StatelessWidget {
  final String eyebrow;
  final String title;
  final String? paragraph;
  final Color eyebrowColor;
  final Color titleColor;
  final Color paragraphColor;
  const SectionHead({
    super.key,
    required this.eyebrow,
    required this.title,
    this.paragraph,
    this.eyebrowColor = AppColors.accentCyan,
    this.titleColor = AppColors.navyDeep,
    this.paragraphColor = AppColors.inkSoft,
  });

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 640),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Eyebrow(text: eyebrow, color: eyebrowColor),
          Text(title, style: headingStyle(fontSize: 36, color: titleColor)),
          if (paragraph != null) ...[
            const SizedBox(height: 10),
            Text(
              paragraph!,
              style: bodyStyle(fontSize: 16, color: paragraphColor),
            ),
          ],
        ],
      ),
    );
  }
}

class SectionWrap extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  const SectionWrap({super.key, required this.child, this.padding});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: kMaxContentWidth),
        child: Padding(
          padding: padding ?? const EdgeInsets.symmetric(horizontal: 32),
          child: child,
        ),
      ),
    );
  }
}

/// Small rounded pill used for the stamp row and tag lists.
class Chip2 extends StatelessWidget {
  final String label;
  final bool pill;
  const Chip2({super.key, required this.label, this.pill = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: pill
            ? AppColors.accentBlue.withValues(alpha: 0.07)
            : AppColors.panelAlt,
        borderRadius: BorderRadius.circular(pill ? 20 : 3),
        border: pill
            ? Border.all(color: AppColors.accentBlue.withValues(alpha: 0.5))
            : null,
      ),
      child: Text(
        label,
        style: monoStyle(
          fontSize: pill ? 11 : 11.5,
          color: pill ? AppColors.navyDeep : AppColors.inkSoft,
          letterSpacing: pill ? 0.08 * 11 : 0,
        ),
      ),
    );
  }
}

/// Solid navy CTA with a soft electric-blue glow, matching the accent color.
class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final EdgeInsets padding;
  const PrimaryButton({
    super.key,
    required this.label,
    required this.onTap,
    this.padding = const EdgeInsets.symmetric(horizontal: 24, vertical: 13),
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(2),
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          color: AppColors.navyDeep,
          borderRadius: BorderRadius.circular(2),
          boxShadow: [
            BoxShadow(
              color: AppColors.accentBlue.withValues(alpha: 0.28),
              blurRadius: 22,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Text(
          label,
          style: bodyStyle(
            fontSize: 14,
            weight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

class GhostButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const GhostButton({super.key, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(2),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 13),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.navyDeep),
          borderRadius: BorderRadius.circular(2),
        ),
        child: Text(
          label,
          style: bodyStyle(
            fontSize: 14,
            weight: FontWeight.w600,
            color: AppColors.navyDeep,
          ),
        ),
      ),
    );
  }
}

class LiveDot extends StatelessWidget {
  const LiveDot({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 7,
      height: 7,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.liveDot,
        boxShadow: [
          BoxShadow(
            color: AppColors.liveDot.withValues(alpha: 0.25),
            blurRadius: 0,
            spreadRadius: 3,
          ),
        ],
      ),
    );
  }
}
