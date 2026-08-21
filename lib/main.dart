import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'theme/app_colors.dart';
import 'widgets/nav_bar.dart';
import 'widgets/hero_section.dart';
import 'widgets/about_section.dart';
import 'widgets/services_section.dart';
import 'widgets/reach_section.dart';
import 'widgets/industries_section.dart';
import 'widgets/process_section.dart';
import 'widgets/testimonials_section.dart';
import 'widgets/contact_section.dart';
import 'widgets/footer.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CIRA Tech Systems',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.bg,
        fontFamily: GoogleFonts.ibmPlexSans().fontFamily,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.navyDeep,
          brightness: Brightness.light,
          primary: AppColors.navyDeep,
          secondary: AppColors.accentCyan,
          surface: AppColors.panel,
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  final ScrollController _scrollController = ScrollController();
  final Map<String, GlobalKey> _sectionKeys = {
    'home': GlobalKey(),
    'about': GlobalKey(),
    'job-support': GlobalKey(),
    'sap': GlobalKey(),
    'reach': GlobalKey(),
    'industries': GlobalKey(),
    'process': GlobalKey(),
    'contact': GlobalKey(),
  };
  late AnimationController _heroAnimationController;
  late Animation<double> _heroFadeAnimation;
  late Animation<Offset> _heroSlideAnimation;

  @override
  void initState() {
    super.initState();
    _heroAnimationController = AnimationController(
      duration: const Duration(milliseconds: 900),
      vsync: this,
    );

    _heroFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _heroAnimationController, curve: Curves.easeOut),
    );

    _heroSlideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.08), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _heroAnimationController,
            curve: Curves.easeOut,
          ),
        );

    _heroAnimationController.forward();
  }

  @override
  void dispose() {
    _heroAnimationController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToSection(String sectionId) {
    final key = _sectionKeys[sectionId];
    if (key != null && key.currentContext != null) {
      Scrollable.ensureVisible(
        key.currentContext!,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          NavBar(onNavigate: _scrollToSection),
          Expanded(
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: [
                  Container(
                    key: _sectionKeys['home'],
                    child: HeroSection(
                      fadeAnimation: _heroFadeAnimation,
                      slideAnimation: _heroSlideAnimation,
                      onNavigate: _scrollToSection,
                    ),
                  ),
                  Container(
                    key: _sectionKeys['about'],
                    child: const AboutSection(),
                  ),
                  ServicesSection(
                    jobSupportKey: _sectionKeys['job-support']!,
                    sapKey: _sectionKeys['sap']!,
                  ),
                  Container(
                    key: _sectionKeys['reach'],
                    child: const ReachSection(),
                  ),
                  Container(
                    key: _sectionKeys['industries'],
                    child: const IndustriesSection(),
                  ),
                  Container(
                    key: _sectionKeys['process'],
                    child: const ProcessSection(),
                  ),
                  const TestimonialsSection(),
                  Container(
                    key: _sectionKeys['contact'],
                    child: const ContactSection(),
                  ),
                  Footer(onNavigate: _scrollToSection),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
