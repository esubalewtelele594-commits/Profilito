import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/section_wrapper.dart';

class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  static const _services = [
    {
      'icon': Icons.web,
      'title': 'Full-Stack Web Dev',
      'desc': 'End-to-end MERN stack applications with scalable architecture.',
    },
    {
      'icon': Icons.phone_android,
      'title': 'Mobile App Dev',
      'desc': 'Cross-platform Flutter apps for iOS and Android.',
    },
    {
      'icon': Icons.memory,
      'title': 'IoT System Dev',
      'desc': 'Hardware-software integration for real-world automation.',
    },
    {
      'icon': Icons.dashboard,
      'title': 'Frontend (React)',
      'desc': 'Responsive, modern UIs with React and Tailwind.',
    },
    {
      'icon': Icons.api,
      'title': 'Backend APIs',
      'desc': 'RESTful APIs and system design with Node.js & Express.',
    },
    {
      'icon': Icons.rocket_launch,
      'title': 'Deployment',
      'desc': 'System deployment, installation, and on-site setup.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final cols = MediaQuery.of(context).size.width < 700
        ? 1
        : (MediaQuery.of(context).size.width < 1000 ? 2 : 3);
    return SectionWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(
            title: 'Services',
            subtitle: 'What I can do for you',
          ),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: cols,
              crossAxisSpacing: 20,
              mainAxisSpacing: 20,
              childAspectRatio: cols == 1 ? 2.2 : 1.6,
            ),
            itemCount: _services.length,
            itemBuilder: (_, i) => _ServiceCard(
              icon: _services[i]['icon'] as IconData,
              title: _services[i]['title'] as String,
              desc: _services[i]['desc'] as String,
            ),
          ),
        ],
      ),
    );
  }
}

class _ServiceCard extends StatefulWidget {
  final IconData icon;
  final String title, desc;
  const _ServiceCard({
    required this.icon,
    required this.title,
    required this.desc,
  });

  @override
  State<_ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<_ServiceCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: _hovered ? kCard : kSurface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: _hovered ? kAccent.withOpacity(0.5) : kCard,
          ),
          boxShadow: _hovered
              ? [BoxShadow(color: kAccent.withOpacity(0.15), blurRadius: 20)]
              : [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: kAccent.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(widget.icon, color: kAccent, size: 22),
            ),
            const SizedBox(height: 16),
            Text(
              widget.title,
              style: const TextStyle(
                color: kText,
                fontWeight: FontWeight.w600,
                fontSize: 15,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              widget.desc,
              style: const TextStyle(
                color: kTextMuted,
                fontSize: 13,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
