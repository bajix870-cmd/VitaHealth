import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final background = isDark
        ? const Color(0xFF101522)
        : const Color(0xFFF5F8FA);

    final titleColor = isDark ? Colors.white : const Color(0xFF142235);

    final subtitleColor = isDark
        ? const Color(0xFF9CAFC0)
        : const Color(0xFF64748B);

    final cardColor = isDark ? const Color(0xFF1A2232) : Colors.white;

    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 50),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'ABOUT VITAHEALTH',
                    style: TextStyle(
                      color: Color(0xFF16B8A6),
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Healthcare Without Boundaries',
                    style: TextStyle(
                      color: titleColor,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'VitaHealth is a virtual hospital designed to make '
                    'healthcare more accessible through digital technology, '
                    'connecting patients with medical professionals.',
                    style: TextStyle(
                      color: subtitleColor,
                      fontSize: 14,
                      height: 1.8,
                    ),
                  ),

                  const SizedBox(height: 50),

                  // Mission and Vision
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final isWide = constraints.maxWidth >= 650;

                      final mission = _InfoCard(
                        icon: Icons.flag_outlined,
                        title: 'Our Mission',
                        description:
                            'To simplify access to healthcare by providing '
                            'convenient digital services and connecting '
                            'patients with qualified medical professionals.',
                        cardColor: cardColor,
                        titleColor: titleColor,
                        subtitleColor: subtitleColor,
                      );

                      final vision = _InfoCard(
                        icon: Icons.visibility_outlined,
                        title: 'Our Vision',
                        description:
                            'To contribute to a future where quality '
                            'healthcare is accessible, connected, and '
                            'supported by modern digital technologies.',
                        cardColor: cardColor,
                        titleColor: titleColor,
                        subtitleColor: subtitleColor,
                      );

                      if (isWide) {
                        return Row(
                          children: [
                            Expanded(child: mission),
                            const SizedBox(width: 20),
                            Expanded(child: vision),
                          ],
                        );
                      }

                      return Column(
                        children: [mission, const SizedBox(height: 20), vision],
                      );
                    },
                  ),

                  const SizedBox(height: 60),

                  Text(
                    'Why Choose VitaHealth?',
                    style: TextStyle(
                      color: titleColor,
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 25),

                  LayoutBuilder(
                    builder: (context, constraints) {
                      final columns = constraints.maxWidth >= 850
                          ? 3
                          : constraints.maxWidth >= 550
                          ? 2
                          : 1;

                      final cardWidth =
                          (constraints.maxWidth - (columns - 1) * 20) / columns;

                      final features = [
                        {
                          'icon': Icons.medical_services_outlined,
                          'title': 'Qualified Specialists',
                          'description':
                              'Connect with experienced medical professionals.',
                        },
                        {
                          'icon': Icons.access_time,
                          'title': 'Convenient Access',
                          'description': 'Explore healthcare services whenever you need them.',
                        },
                        {
                          'icon': Icons.security_outlined,
                          'title': 'Patient Privacy',
                          'description': 'Designed with patient privacy and data security in mind.',
                        },
                        {
                          'icon': Icons.calendar_month_outlined,
                          'title': 'Easy Appointments',
                          'description': 'Find doctors and manage appointments conveniently.',
                        },
                        {
                          'icon': Icons.devices_outlined,
                          'title': 'Digital Healthcare',
                          'description': 'Use technology to simplify your healthcare journey.',
                        },
                        {
                          'icon': Icons.support_agent_outlined,
                          'title': 'Patient Support',
                          'description': 'Access support throughout your healthcare experience.',
                        },
                      ];

                      return Wrap(
                        spacing: 20,
                        runSpacing: 20,
                        children: features.map((feature) {
                          return SizedBox(
                            width: cardWidth,
                            child: _FeatureCard(
                              icon: feature['icon'] as IconData,
                              title: feature['title'] as String,
                              description: feature['description'] as String,
                              cardColor: cardColor,
                              titleColor: titleColor,
                              subtitleColor: subtitleColor,
                            ),
                          );
                        }).toList(),
                      );
                    },
                  ),

                  const SizedBox(height: 60),

                  // Closing banner
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(35),
                    decoration: BoxDecoration(
                      color: const Color(0xFF16B8A6),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.favorite_outline,
                          color: Colors.white,
                          size: 38,
                        ),
                        const SizedBox(height: 18),
                        const Text(
                          'Your Health, Our Priority',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Discover a simpler way to access healthcare '
                          'with VitaHealth.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            height: 1.7,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final Color cardColor;
  final Color titleColor;
  final Color subtitleColor;

  const _InfoCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.cardColor,
    required this.titleColor,
    required this.subtitleColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF16B8A6).withValues(alpha: 0.12),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: const Color(0xFF16B8A6), size: 32),
          const SizedBox(height: 20),
          Text(
            title,
            style: TextStyle(
              color: titleColor,
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: TextStyle(color: subtitleColor, fontSize: 13, height: 1.8),
          ),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final Color cardColor;
  final Color titleColor;
  final Color subtitleColor;

  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.cardColor,
    required this.titleColor,
    required this.subtitleColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xFF16B8A6).withValues(alpha: 0.12),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: const Color(0xFF16B8A6), size: 29),
          const SizedBox(height: 17),
          Text(
            title,
            style: TextStyle(
              color: titleColor,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            description,
            style: TextStyle(color: subtitleColor, fontSize: 12, height: 1.7),
          ),
        ],
      ),
    );
  }
}
