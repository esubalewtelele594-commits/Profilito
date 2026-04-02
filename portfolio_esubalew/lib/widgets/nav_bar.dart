import 'package:flutter/material.dart';
import '../theme.dart';

class NavBar extends StatelessWidget {
  final List<GlobalKey> sectionKeys;
  const NavBar({super.key, required this.sectionKeys});

  void _scrollTo(GlobalKey key) {
    final ctx = key.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 700;
    final labels = [
      'About',
      'Services',
      'Skills',
      'Experience',
      'Projects',
      'Contact',
    ];

    return Container(
      color: kBg.withOpacity(0.95),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ShaderMask(
            shaderCallback: (b) => const LinearGradient(
              colors: [kAccent, kAccent2],
            ).createShader(b),
            child: const Text(
              'ET.dev',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          if (!isMobile)
            Row(
              children: List.generate(labels.length, (i) {
                return TextButton(
                  onPressed: () => _scrollTo(sectionKeys[i]),
                  child: Text(
                    labels[i],
                    style: const TextStyle(color: kTextMuted, fontSize: 14),
                  ),
                );
              }),
            ),
        ],
      ),
    );
  }
}
