import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/section_wrapper.dart';

class ScreenshotsSection extends StatelessWidget {
  const ScreenshotsSection({super.key});

  static const _items = [
    {
      'label': 'Fuel Automation App',
      'desc': 'Real-time fuel monitoring system',
      'icon': Icons.local_gas_station,
    },
    {
      'label': 'Web Dashboard',
      'desc': 'MERN stack admin dashboard',
      'icon': Icons.dashboard,
    },
    {
      'label': 'Bingo Web App',
      'desc': 'Multiplayer online bingo system',
      'icon': Icons.grid_on,
    },
    {
      'label': 'Mobile UI',
      'desc': 'Flutter mobile interface',
      'icon': Icons.phone_android,
    },
    {
      'label': 'IoT Control Panel',
      'desc': 'Hardware control interface',
      'icon': Icons.memory,
    },
    {
      'label': 'Station Monitor',
      'desc': 'On-site deployment view',
      'icon': Icons.monitor,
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
            title: 'App Screenshots',
            subtitle: 'Visual showcase of my work',
          ),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: cols,
              crossAxisSpacing: 20,
              mainAxisSpacing: 20,
              childAspectRatio: cols == 1 ? 1.6 : 1.2,
            ),
            itemCount: _items.length,
            itemBuilder: (_, i) => _ScreenshotCard(item: _items[i]),
          ),
        ],
      ),
    );
  }
}

class _ScreenshotCard extends StatefulWidget {
  final Map<String, dynamic> item;
  const _ScreenshotCard({required this.item});

  @override
  State<_ScreenshotCard> createState() => _ScreenshotCardState();
}

class _ScreenshotCardState extends State<_ScreenshotCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: kCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _hovered ? kAccent.withOpacity(0.4) : kBg),
          boxShadow: _hovered
              ? [BoxShadow(color: kAccent.withOpacity(0.1), blurRadius: 20)]
              : [],
        ),
        child: Column(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      kAccent.withOpacity(0.15),
                      kAccent2.withOpacity(0.08),
                    ],
                  ),
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(16),
                  ),
                ),
                child: Center(
                  child: Icon(
                    widget.item['icon'] as IconData,
                    size: 56,
                    color: kAccent.withOpacity(0.6),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.item['label'] as String,
                    style: const TextStyle(
                      color: kText,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.item['desc'] as String,
                    style: const TextStyle(color: kTextMuted, fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
