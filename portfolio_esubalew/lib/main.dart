import 'package:flutter/material.dart';
import 'theme.dart';
import 'widgets/nav_bar.dart';
import 'sections/hero.dart';
import 'sections/about.dart';
import 'sections/services.dart';
import 'sections/skills.dart';
import 'sections/experience.dart';
import 'sections/projects.dart';
import 'sections/screenshots.dart';
import 'sections/education.dart';
import 'sections/contact.dart';

void main() => runApp(const PortfolioApp());

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Esubalew Telele – Portfolio',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      home: const PortfolioHome(),
    );
  }
}

class PortfolioHome extends StatefulWidget {
  const PortfolioHome({super.key});

  @override
  State<PortfolioHome> createState() => _PortfolioHomeState();
}

class _PortfolioHomeState extends State<PortfolioHome> {
  // Keys for nav scroll targets: About, Services, Skills, Experience, Projects, Contact
  final List<GlobalKey> _keys = List.generate(6, (_) => GlobalKey());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          NavBar(sectionKeys: _keys),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const HeroSection(),
                  KeyedSubtree(key: _keys[0], child: const AboutSection()),
                  KeyedSubtree(key: _keys[1], child: const ServicesSection()),
                  KeyedSubtree(key: _keys[2], child: const SkillsSection()),
                  KeyedSubtree(key: _keys[3], child: const ExperienceSection()),
                  KeyedSubtree(key: _keys[4], child: const ProjectsSection()),
                  const ScreenshotsSection(),
                  const EducationSection(),
                  KeyedSubtree(key: _keys[5], child: const ContactSection()),
                  _Footer(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF060A14),
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: const Center(
        child: Text(
          '© 2025 Esubalew Telele · Built with Flutter',
          style: TextStyle(color: kTextMuted, fontSize: 13),
        ),
      ),
    );
  }
}
