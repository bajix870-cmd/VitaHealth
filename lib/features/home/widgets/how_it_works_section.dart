import 'package:flutter/material.dart';

class HowItWorksSection extends StatelessWidget {
  const HowItWorksSection({super.key});

  static const List<Map<String, dynamic>> steps = [
    {
      'number': '01',
      'icon': Icons.search,
      'title': 'Find Your Doctor',
      'description': 'Browse our medical departments and find the right specialist for your needs.',
    },
    {
      'number': '02',
      'icon': Icons.calendar_month_outlined,
      'title': 'Book Appointment',
      'description': 'Choose a suitable date and time and schedule your appointment easily.',
    },
    {
      'number': '03',
      'icon': Icons.video_call_outlined,
      'title': 'Get Medical Care',
      'description': 'Connect with your doctor and receive professional medical care remotely.',
    },
  ];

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

    return Container(
      width: double.infinity,
      color: background,
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 70),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              const Text(
                'SIMPLE AND CONVENIENT',
                style: TextStyle(
                  color: Color(0xFF16B8A6),
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),

              const SizedBox(height: 14),

              Text(
                'How VitaHealth works',
                style: TextStyle(
                  color: titleColor,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 12),

              Text(
                'Quality healthcare in three simple steps.',
                style: TextStyle(color: subtitleColor, fontSize: 13),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 45),

              LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth >= 650;

                  if (isWide) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: steps.map((step) {
                        return Expanded(
                          child: _StepCard(step: step, isDark: isDark),
                        );
                      }).toList(),
                    );
                  }

                  return Column(
                    children: steps.map((step) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 18),
                        child: _StepCard(step: step, isDark: isDark),
                      );
                    }).toList(),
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

class _StepCard extends StatelessWidget {
  final Map<String, dynamic> step;
  final bool isDark;

  const _StepCard({required this.step, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final cardColor = isDark ? const Color(0xFF1A2232) : Colors.white;

    final titleColor = isDark ? Colors.white : const Color(0xFF142235);

    final subtitleColor = isDark
        ? const Color(0xFF9CAFC0)
        : const Color(0xFF64748B);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      padding: const EdgeInsets.all(25),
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: const Color(0xFF16B8A6).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  step['icon'],
                  color: const Color(0xFF16B8A6),
                  size: 25,
                ),
              ),
              Text(
                step['number'],
                style: const TextStyle(
                  color: Color(0xFF16B8A6),
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 22),

          Text(
            step['title'],
            style: TextStyle(
              color: titleColor,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 12),

          Text(
            step['description'],
            style: TextStyle(color: subtitleColor, fontSize: 12, height: 1.7),
          ),
        ],
      ),
    );
  }
}
