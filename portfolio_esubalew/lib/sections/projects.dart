import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/section_wrapper.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  static const _projects = [
    {
      'title': 'Fuel Automation System',
      'desc':
          'IoT-based fuel monitoring and control system with real-time tracking dashboard and mobile app for station operators.',
      'tags': ['Flutter', 'MERN', 'IoT', 'Hardware'],
      'color': kAccent,
    },
    {
      'title': 'Bingo Web App',
      'desc':
          'Multiplayer online bingo system built with MERN stack featuring real-time gameplay, user authentication, and game logic.',
      'tags': ['React', 'Node.js', 'MongoDB', 'Socket.io'],
      'color': kAccent2,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 700;
    return SectionWrapper(
      bg: kSurface,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(title: 'Projects', subtitle: 'Things I\'ve built'),
          isMobile
              ? Column(
                  children: _projects
                      .map(
                        (p) => Padding(
                          padding: const EdgeInsets.only(bottom: 20),
                          child: _ProjectCard(project: p),
                        ),
                      )
                      .toList(),
                )
              : Row(
                  children: _projects
                      .map(
                        (p) => Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(right: 20),
                            child: _ProjectCard(project: p),
                          ),
                        ),
                      )
                      .toList(),
                ),
        ],
      ),
    );
  }
}

class _ProjectCard extends StatefulWidget {
  final Map<String, dynamic> project;
  const _ProjectCard({required this.project});

  @override
  State<_ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<_ProjectCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final color = widget.project['color'] as Color;
    final tags = widget.project['tags'] as List<String>;
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(28),
        decoration: BoxDecoration(
          color: kCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _hovered ? color.withOpacity(0.5) : kBg),
          boxShadow: _hovered
              ? [BoxShadow(color: color.withOpacity(0.15), blurRadius: 24)]
              : [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [color.withOpacity(0.3), color.withOpacity(0.1)],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.folder_open, color: color, size: 24),
            ),
            const SizedBox(height: 20),
            Text(
              widget.project['title'] as String,
              style: const TextStyle(
                color: kText,
                fontWeight: FontWeight.w600,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              widget.project['desc'] as String,
              style: const TextStyle(
                color: kTextMuted,
                fontSize: 14,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: tags
                  .map(
                    (t) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: color.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        t,
                        style: TextStyle(color: color, fontSize: 12),
                      ),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                _iconBtn(Icons.open_in_new, 'Live Demo', color),
                const SizedBox(width: 12),
                _iconBtn(Icons.code, 'Source', kTextMuted),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _iconBtn(IconData icon, String label, Color color) => InkWell(
    onTap: () {},
    child: Row(
      children: [
        Icon(icon, color: color, size: 16),
        const SizedBox(width: 4),
        Text(label, style: TextStyle(color: color, fontSize: 13)),
      ],
    ),
  );
}
