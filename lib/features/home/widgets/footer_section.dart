import 'package:flutter/material.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final background = isDark
        ? const Color(0xFF0B111C)
        : const Color(0xFF142235);

    const titleColor = Colors.white;
    const subtitleColor = Color(0xFF9CAFC0);

    return Container(
      width: double.infinity,
      color: background,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 55),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LayoutBuilder(
                builder: (context, constraints) {
                  final width = constraints.maxWidth;

                  final columns = [
                    _FooterBrand(
                      titleColor: titleColor,
                      subtitleColor: subtitleColor,
                    ),
                    const _FooterLinks(
                      title: 'Quick Links',
                      links: [
                        'Home',
                        'Medical Departments',
                        'Doctors',
                        'About Us',
                      ],
                    ),
                    const _FooterLinks(
                      title: 'Our Services',
                      links: [
                        'Online Consultation',
                        'Appointments',
                        'Patient Support',
                        'Urgent Care',
                      ],
                    ),
                    const _FooterContact(subtitleColor: subtitleColor),
                  ];

                  if (width >= 900) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: columns.map((column) {
                        return Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(right: 20),
                            child: column,
                          ),
                        );
                      }).toList(),
                    );
                  }

                  if (width >= 550) {
                    return Wrap(
                      spacing: 35,
                      runSpacing: 35,
                      children: columns.map((column) {
                        return SizedBox(width: (width - 35) / 2, child: column);
                      }).toList(),
                    );
                  }

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: columns.map((column) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 30),
                        child: SizedBox(width: double.infinity, child: column),
                      );
                    }).toList(),
                  );
                },
              ),

              const SizedBox(height: 35),

              Divider(color: Colors.white.withValues(alpha: 0.12)),

              const SizedBox(height: 22),

              LayoutBuilder(
                builder: (context, constraints) {
                  final isSmall = constraints.maxWidth < 550;

                  if (isSmall) {
                    return const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '© 2026 VitaHealth. All rights reserved.',
                          style: TextStyle(color: subtitleColor, fontSize: 11),
                        ),
                        SizedBox(height: 12),
                        Text(
                          'Privacy Policy  •  Terms of Service',
                          style: TextStyle(color: subtitleColor, fontSize: 11),
                        ),
                      ],
                    );
                  }

                  return const Wrap(
                    spacing: 20,
                    runSpacing: 12,
                    alignment: WrapAlignment.spaceBetween,
                    children: [
                      Text(
                        '© 2026 VitaHealth. All rights reserved.',
                        style: TextStyle(color: subtitleColor, fontSize: 11),
                      ),
                      Text(
                        'Privacy Policy  •  Terms of Service',
                        style: TextStyle(color: subtitleColor, fontSize: 11),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FooterBrand extends StatelessWidget {
  final Color titleColor;
  final Color subtitleColor;

  const _FooterBrand({required this.titleColor, required this.subtitleColor});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Icon(
              Icons.monitor_heart_outlined,
              color: Color(0xFF16B8A6),
              size: 30,
            ),
            SizedBox(width: 9),
            Text(
              'VitaHealth',
              style: TextStyle(
                color: Colors.white,
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          'Your trusted virtual hospital, connecting you with quality healthcare anytime, anywhere.',
          style: TextStyle(color: subtitleColor, fontSize: 12, height: 1.8),
        ),
      ],
    );
  }
}

class _FooterLinks extends StatelessWidget {
  final String title;
  final List<String> links;

  const _FooterLinks({required this.title, required this.links});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 18),
        ...links.map((link) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 13),
            child: InkWell(
              onTap: () {},
              child: Text(
                link,
                style: const TextStyle(color: Color(0xFF9CAFC0), fontSize: 12),
              ),
            ),
          );
        }),
      ],
    );
  }
}

class _FooterContact extends StatelessWidget {
  final Color subtitleColor;

  const _FooterContact({required this.subtitleColor});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Contact Us',
          style: TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 18),
        _contactItem(
          Icons.email_outlined,
          'support@vitahealth.com',
          subtitleColor,
        ),
        _contactItem(Icons.phone_outlined, '+1 234 567 890', subtitleColor),
        _contactItem(
          Icons.location_on_outlined,
          'Virtual Healthcare Services',
          subtitleColor,
        ),
        const SizedBox(height: 15),
        const Row(
          children: [
            Icon(Icons.facebook, color: Color(0xFF16B8A6), size: 20),
            SizedBox(width: 14),
            Icon(Icons.camera_alt_outlined, color: Color(0xFF16B8A6), size: 20),
            SizedBox(width: 14),
            Icon(Icons.alternate_email, color: Color(0xFF16B8A6), size: 20),
          ],
        ),
      ],
    );
  }

  Widget _contactItem(IconData icon, String text, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: const Color(0xFF16B8A6), size: 17),
          const SizedBox(width: 10),
          Expanded(
            child: Text(text, style: TextStyle(color: color, fontSize: 11)),
          ),
        ],
      ),
    );
  }
}
