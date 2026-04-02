import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/section_wrapper.dart';

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _msgCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 700;
    return SectionWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(
            title: 'Contact Me',
            subtitle: "Let's work together",
          ),
          isMobile
              ? Column(children: [_info(), const SizedBox(height: 32), _form()])
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 2, child: _info()),
                    const SizedBox(width: 48),
                    Expanded(flex: 3, child: _form()),
                  ],
                ),
        ],
      ),
    );
  }

  Widget _info() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text(
        "Have a project in mind or want to collaborate? I'd love to hear from you.",
        style: TextStyle(color: kTextMuted, fontSize: 15, height: 1.7),
      ),
      const SizedBox(height: 32),
      _contactItem(Icons.email, 'Email', 'esubalewtelele594@gmail.com'),
      const SizedBox(height: 16),
      _contactItem(Icons.telegram, 'Telegram', '@your_username'),
      const SizedBox(height: 16),
      _contactItem(Icons.location_on, 'Location', 'Addis Ababa, Ethiopia'),
    ],
  );

  Widget _contactItem(IconData icon, String label, String value) => Row(
    children: [
      Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: kAccent.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: kAccent, size: 18),
      ),
      const SizedBox(width: 14),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: kTextMuted, fontSize: 12)),
          Text(value, style: const TextStyle(color: kText, fontSize: 14)),
        ],
      ),
    ],
  );

  Widget _form() => Container(
    padding: const EdgeInsets.all(32),
    decoration: BoxDecoration(
      color: kCard,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: kAccent.withOpacity(0.2)),
    ),
    child: Column(
      children: [
        _field('Name', _nameCtrl, Icons.person),
        const SizedBox(height: 16),
        _field('Email', _emailCtrl, Icons.email),
        const SizedBox(height: 16),
        _field('Message', _msgCtrl, Icons.message, maxLines: 5),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: _send,
            icon: const Icon(Icons.send, size: 18),
            label: const Text(
              'Send Message',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: kAccent,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ),
      ],
    ),
  );

  Widget _field(
    String label,
    TextEditingController ctrl,
    IconData icon, {
    int maxLines = 1,
  }) => TextField(
    controller: ctrl,
    maxLines: maxLines,
    style: const TextStyle(color: kText),
    decoration: InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: kTextMuted),
      prefixIcon: maxLines == 1
          ? Icon(icon, color: kTextMuted, size: 18)
          : null,
      filled: true,
      fillColor: kBg,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: kAccent.withOpacity(0.2)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: kAccent.withOpacity(0.2)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: kAccent),
      ),
    ),
  );

  void _send() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Message sent! I\'ll get back to you soon.'),
        backgroundColor: kAccent,
      ),
    );
    _nameCtrl.clear();
    _emailCtrl.clear();
    _msgCtrl.clear();
  }
}
