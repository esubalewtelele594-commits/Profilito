import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/section_wrapper.dart';

class EducationSection extends StatelessWidget {
  const EducationSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionWrapper(
      bg: kSurface,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(title: 'Education & Languages'),
          const _EduCard(
            school: 'Addis Ababa Science and Technology University',
            degree: "Bachelor's Degree in Electrical & Computer Engineering",
            period: '2021 – 2025',
          ),
          const SizedBox(height: 40),
          const Text(
            'Languages',
            style: TextStyle(
              color: kText,
              fontWeight: FontWeight.w600,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 16),
          const Row(
            children: [
              _LangBadge(lang: 'English', level: 'Full Professional'),
              SizedBox(width: 16),
              _LangBadge(lang: 'Amharic', level: 'Native'),
            ],
          ),
        ],
      ),
    );
  }
}

class _EduCard extends StatelessWidget {
  final String school, degree, period;
  const _EduCard({
    required this.school,
    required this.degree,
    required this.period,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: kCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: kAccent.withOpacity(0.2)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: kAccent.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.school, color: kAccent, size: 28),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  school,
                  style: const TextStyle(
                    color: kText,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  degree,
                  style: const TextStyle(color: kTextMuted, fontSize: 14),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: kAccent.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    period,
                    style: const TextStyle(color: kAccent, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LangBadge extends StatelessWidget {
  final String lang, level;
  const _LangBadge({required this.lang, required this.level});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        color: kCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: kAccent.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Text(
            lang,
            style: const TextStyle(
              color: kText,
              fontWeight: FontWeight.w600,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 4),
          Text(level, style: const TextStyle(color: kTextMuted, fontSize: 12)),
        ],
      ),
    );
  }
}
