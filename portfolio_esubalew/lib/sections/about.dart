import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/section_wrapper.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 700;
    return SectionWrapper(
      bg: kSurface,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(title: 'About Me'),
          isMobile
              ? _content(context)
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 3, child: _content(context)),
                    const SizedBox(width: 60),
                    Expanded(flex: 2, child: _stats()),
                  ],
                ),
        ],
      ),
    );
  }

  Widget _content(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text(
        'I am a MERN and Flutter Developer with a background in Electrical and Computer Engineering. I specialize in full-stack development and IoT-based systems, combining software and hardware to create efficient real-world solutions.',
        style: TextStyle(color: kTextMuted, fontSize: 16, height: 1.8),
      ),
      const SizedBox(height: 16),
      const Text(
        'I have worked on a fuel automation system, where I developed both mobile and web applications and handled on-site installation at fuel stations.',
        style: TextStyle(color: kTextMuted, fontSize: 16, height: 1.8),
      ),
      const SizedBox(height: 32),
      Wrap(
        spacing: 12,
        runSpacing: 12,
        children: [
          'MERN Stack',
          'Flutter',
          'IoT Systems',
          'Full-Stack',
          'ECE Background',
        ].map((t) => _chip(t)).toList(),
      ),
    ],
  );

  Widget _stats() => Column(
    children: [
      _statCard('1+', 'Year Experience'),
      const SizedBox(height: 16),
      _statCard('2+', 'Projects Completed'),
      const SizedBox(height: 16),
      _statCard('2', 'Languages Spoken'),
    ],
  );

  Widget _statCard(String value, String label) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(24),
    decoration: BoxDecoration(
      color: kCard,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: kAccent.withOpacity(0.2)),
    ),
    child: Column(
      children: [
        ShaderMask(
          shaderCallback: (b) =>
              const LinearGradient(colors: [kAccent, kAccent2]).createShader(b),
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: kTextMuted, fontSize: 13)),
      ],
    ),
  );

  Widget _chip(String label) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
    decoration: BoxDecoration(
      color: kAccent.withOpacity(0.1),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: kAccent.withOpacity(0.3)),
    ),
    child: Text(label, style: const TextStyle(color: kAccent, fontSize: 13)),
  );
}
