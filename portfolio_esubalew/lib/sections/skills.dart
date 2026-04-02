import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/section_wrapper.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 700;
    return SectionWrapper(
      bg: kSurface,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(
            title: 'Skills',
            subtitle: 'Technologies & tools I work with',
          ),
          isMobile
              ? Column(children: _groups())
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: _groups()
                      .map(
                        (w) => Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(right: 16),
                            child: w,
                          ),
                        ),
                      )
                      .toList(),
                ),
        ],
      ),
    );
  }

  List<Widget> _groups() => [
    _SkillGroup(
      title: 'Programming',
      icon: Icons.code,
      skills: [
        ('JavaScript / MERN', 0.9),
        ('Flutter / Dart', 0.85),
        ('Python', 0.75),
        ('Java', 0.65),
        ('C++', 0.6),
      ],
    ),
    _SkillGroup(
      title: 'Engineering',
      icon: Icons.settings,
      skills: [
        ('SCADA Systems', 0.75),
        ('PLC Programming', 0.7),
        ('Electrical Design', 0.8),
        ('Motor Control', 0.7),
        ('Physical Computing', 0.75),
      ],
    ),
    _SkillGroup(
      title: 'Tools',
      icon: Icons.build,
      skills: [
        ('MATLAB', 0.65),
        ('Teamcenter', 0.6),
        ('Web AppBuilder', 0.65),
        ('Project Management', 0.8),
        ('Problem Solving', 0.95),
      ],
    ),
  ];
}

class _SkillGroup extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<(String, double)> skills;
  const _SkillGroup({
    required this.title,
    required this.icon,
    required this.skills,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: kCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: kAccent.withOpacity(0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: kAccent, size: 18),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  color: kText,
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ...skills.map((s) => _SkillBar(label: s.$1, value: s.$2)),
        ],
      ),
    );
  }
}

class _SkillBar extends StatelessWidget {
  final String label;
  final double value;
  const _SkillBar({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: const TextStyle(color: kTextMuted, fontSize: 13),
              ),
              Text(
                '${(value * 100).toInt()}%',
                style: const TextStyle(color: kAccent, fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: value,
              minHeight: 6,
              backgroundColor: kBg,
              valueColor: const AlwaysStoppedAnimation<Color>(kAccent),
            ),
          ),
        ],
      ),
    );
  }
}
