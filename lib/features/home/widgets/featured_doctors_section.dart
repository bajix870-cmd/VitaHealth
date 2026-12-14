import 'package:flutter/material.dart';

class FeaturedDoctorsSection extends StatelessWidget {
  const FeaturedDoctorsSection({super.key});

  static const List<Map<String, dynamic>> doctors = [
    {
      'name': 'Dr. Sarah Johnson',
      'specialty': 'Cardiologist',
      'rating': '4.9',
      'experience': '12 years',
      'icon': Icons.favorite,
    },
    {
      'name': 'Dr. Michael Chen',
      'specialty': 'Neurologist',
      'rating': '4.8',
      'experience': '10 years',
      'icon': Icons.psychology,
    },
    {
      'name': 'Dr. Emily Wilson',
      'specialty': 'Pediatrician',
      'rating': '5.0',
      'experience': '8 years',
      'icon': Icons.child_care,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final background = isDark
        ? const Color(0xFF142235)
        : const Color(0xFFEFF5F7);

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
                'OUR MEDICAL TEAM',
                style: TextStyle(
                  color: Color(0xFF16B8A6),
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'Meet Our Featured Doctors',
                style: TextStyle(
                  color: titleColor,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                'Experienced professionals dedicated to your health.',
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
                    children: doctors.map((doctor) {
                      return SizedBox(
                        width: cardWidth,
                        child: _DoctorCard(doctor: doctor, isDark: isDark),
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

class _DoctorCard extends StatelessWidget {
  final Map<String, dynamic> doctor;
  final bool isDark;

  const _DoctorCard({required this.doctor, required this.isDark});

  @override
  Widget build(BuildContext context) {
    final cardColor = isDark ? const Color(0xFF1A2B3D) : Colors.white;

    final titleColor = isDark ? Colors.white : const Color(0xFF142235);

    final subtitleColor = isDark
        ? const Color(0xFF9CAFC0)
        : const Color(0xFF64748B);

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF16B8A6).withValues(alpha: 0.12),
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              color: const Color(0xFF16B8A6).withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(
              doctor['icon'] as IconData,
              size: 42,
              color: const Color(0xFF16B8A6),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            doctor['name'] as String,
            style: TextStyle(
              color: titleColor,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 7),
          Text(
            doctor['specialty'] as String,
            style: TextStyle(color: subtitleColor, fontSize: 13),
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _infoItem(
                Icons.star,
                doctor['rating'] as String,
                const Color(0xFFFFB547),
              ),
              _infoItem(
                Icons.work_outline,
                doctor['experience'] as String,
                subtitleColor,
              ),
            ],
          ),
          const SizedBox(height: 22),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF16B8A6),
                side: const BorderSide(color: Color(0xFF16B8A6)),
                padding: const EdgeInsets.symmetric(vertical: 13),
              ),
              child: const Text('View Profile'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoItem(IconData icon, String value, Color color) {
    return Row(
      children: [
        Icon(icon, size: 15, color: color),
        const SizedBox(width: 5),
        Text(value, style: TextStyle(color: color, fontSize: 11)),
      ],
    );
  }
}
