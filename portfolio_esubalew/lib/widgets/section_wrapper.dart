import 'package:flutter/material.dart';
import '../theme.dart';

class SectionWrapper extends StatelessWidget {
  final Widget child;
  final Color? bg;
  const SectionWrapper({super.key, required this.child, this.bg});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final hPad = w < 600
        ? 16.0
        : w < 900
        ? 32.0
        : 48.0;
    return Container(
      color: bg ?? kBg,
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 64, horizontal: hPad),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: child,
        ),
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;
  final String? subtitle;
  const SectionTitle({super.key, required this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 4,
              height: 32,
              decoration: BoxDecoration(
                color: kAccent,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(width: 12),
            Text(
              title,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontSize: 28,
                color: Colors.white,
              ),
            ),
          ],
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 8),
          Text(
            subtitle!,
            style: const TextStyle(color: kTextMuted, fontSize: 15),
          ),
        ],
        const SizedBox(height: 40),
      ],
    );
  }
}
