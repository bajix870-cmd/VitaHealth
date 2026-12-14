import 'package:flutter/material.dart';

class TestimonialsSection extends StatelessWidget {
  const TestimonialsSection({super.key});

  static const List<Map<String, String>> testimonials = [
    {
      'name': 'James Anderson',
      'service': 'Cardiology Patient',
      'review': 'The doctors were very professional and the online consultation was smooth and convenient.',
      'initials': 'JA',
    },
    {
      'name': 'Sophia Martinez',
      'service': 'Neurology Patient',
      'review': 'I received excellent medical care. Booking an appointment was easy and the staff were helpful.',
      'initials': 'SM',
    },
    {
      'name': 'Daniel Wilson',
      'service': 'General Medicine Patient',
      'review': 'A great healthcare experience. I could consult with a specialist without leaving my home.',
      'initials': 'DW',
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
                'PATIENT EXPERIENCES',
                style: TextStyle(
                  color: Color(0xFF16B8A6),
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'What Our Patients Say',
                style: TextStyle(
                  color: titleColor,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                'Real experiences from people who trust VitaHealth.',
                style: TextStyle(color: subtitleColor, fontSize: 13),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              LayoutBuilder(
                builder: (context, constraints) {
                  final columns = constraints.maxWidth >= 850
                      ? 3
                      : constraints.maxWidth >= 550
                      ? 2
                      : 1;

                  final cardWidth =
                      (constraints.maxWidth - (columns - 1) * 20) / columns;

                  return Wrap(
                    spacing: 20,
                    runSpacing: 20,
                    children: testimonials.map((testimonial) {
                      return SizedBox(
                        width: cardWidth,
                        child: _TestimonialCard(
                          testimonial: testimonial,
                          isDark: isDark,
                        ),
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

class _TestimonialCard extends StatelessWidget {
  final Map<String, String> testimonial;
  final bool isDark;

  const _TestimonialCard({required this.testimonial, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final cardColor = isDark ? const Color(0xFF1A2232) : Colors.white;

    final titleColor = isDark ? Colors.white : const Color(0xFF142235);

    final subtitleColor = isDark
        ? const Color(0xFF9CAFC0)
        : const Color(0xFF64748B);

    return Container(
      padding: const EdgeInsets.all(25),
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
          Row(
            children: List.generate(
              5,
              (index) => const Icon(
                Icons.star_rounded,
                color: Color(0xFFFFB547),
                size: 19,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Icon(
            Icons.format_quote_rounded,
            color: const Color(0xFF16B8A6).withValues(alpha: 0.6),
            size: 32,
          ),
          const SizedBox(height: 8),
          Text(
            testimonial['review']!,
            style: TextStyle(color: subtitleColor, fontSize: 13, height: 1.8),
          ),
          const SizedBox(height: 25),
          Divider(color: subtitleColor.withValues(alpha: 0.2)),
          const SizedBox(height: 15),
          Row(
            children: [
              CircleAvatar(
                radius: 23,
                backgroundColor: const Color(0xFF16B8A6)
                    .withValues(alpha: 0.15),
                child: Text(
                  testimonial['initials']!,
                  style: const TextStyle(
                    color: Color(0xFF16B8A6),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      testimonial['name']!,
                      style: TextStyle(
                        color: titleColor,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      testimonial['service']!,
                      style: TextStyle(color: subtitleColor, fontSize: 11),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.verified_rounded,
                color: Color(0xFF16B8A6),
                size: 19,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
