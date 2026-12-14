import 'package:flutter/material.dart';

class MedicalDepartmentsSection extends StatelessWidget {
  const MedicalDepartmentsSection({super.key});

  static const List<Map<String, dynamic>> departments = [
    {
      'name': 'Internal Medicine & Cardiology',
      'doctors': '6 doctors available',
      'icon': Icons.favorite,
    },
    {
      'name': 'Internal Medicine',
      'doctors': '6 doctors available',
      'icon': Icons.medical_services_outlined,
    },
    {
      'name': 'Pediatrics',
      'doctors': '6 doctors available',
      'icon': Icons.child_care,
    },
    {
      'name': 'Dermatology',
      'doctors': '6 doctors available',
      'icon': Icons.spa_outlined,
    },
    {
      'name': 'Orthopedics',
      'doctors': '6 doctors available',
      'icon': Icons.accessibility_new,
    },
    {
      'name': 'Neurology',
      'doctors': '6 doctors available',
      'icon': Icons.psychology_outlined,
    },
    {
      'name': 'Psychiatry',
      'doctors': '6 doctors available',
      'icon': Icons.psychology,
    },
    {
      'name': 'Gynecology & Obstetrics',
      'doctors': '6 doctors available',
      'icon': Icons.pregnant_woman,
    },
    {
      'name': 'Endocrinology',
      'doctors': '6 doctors available',
      'icon': Icons.biotech_outlined,
    },
    {
      'name': 'Oncology',
      'doctors': '6 doctors available',
      'icon': Icons.health_and_safety_outlined,
    },
    {
      'name': 'Urology',
      'doctors': '6 doctors available',
      'icon': Icons.water_drop_outlined,
    },
    {
      'name': 'Ophthalmology',
      'doctors': '6 doctors available',
      'icon': Icons.visibility_outlined,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final backgroundColor = isDark
        ? const Color(0xFF142235)
        : const Color(0xFFF5F8FA);

    final titleColor = isDark ? Colors.white : const Color(0xFF142235);

    final subtitleColor = isDark
        ? const Color(0xFF9CAFC0)
        : const Color(0xFF64748B);

    return Container(
      width: double.infinity,
      color: backgroundColor,
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 65),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              const Text(
                'CARE FOR EVERY NEED',
                style: TextStyle(
                  color: Color(0xFF16B8A6),
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),

              const SizedBox(height: 14),

              Text(
                'Explore our medical departments',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: titleColor,
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                'Find the right specialist for your health journey.',
                textAlign: TextAlign.center,
                style: TextStyle(color: subtitleColor, fontSize: 12),
              ),

              const SizedBox(height: 38),

              LayoutBuilder(
                builder: (context, constraints) {
                  int columns;

                  if (constraints.maxWidth >= 900) {
                    columns = 4;
                  } else if (constraints.maxWidth >= 550) {
                    columns = 2;
                  } else {
                    columns = 1;
                  }

                  const spacing = 14.0;

                  final cardWidth =
                      (constraints.maxWidth - (spacing * (columns - 1))) /
                      columns;

                  return Wrap(
                    spacing: spacing,
                    runSpacing: spacing,
                    children: departments.map((department) {
                      return SizedBox(
                        width: cardWidth,
                        child: _DepartmentCard(
                          name: department['name'],
                          doctors: department['doctors'],
                          icon: department['icon'],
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

class _DepartmentCard extends StatelessWidget {
  final String name;
  final String doctors;
  final IconData icon;
  final bool isDark;

  const _DepartmentCard({
    required this.name,
    required this.doctors,
    required this.icon,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final cardColor = isDark ? const Color(0xFF17283B) : Colors.white;

    final titleColor = isDark ? Colors.white : const Color(0xFF142235);

    final subtitleColor = isDark
        ? const Color(0xFF8FA2B5)
        : const Color(0xFF64748B);

    return Material(
      color: cardColor,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          // Department navigation will be added later.
        },
        child: Container(
          height: 86,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isDark
                  ? Colors.white.withValues(alpha: 0.04)
                  : Colors.black.withValues(alpha: 0.05),
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFF16B8A6).withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: const Color(0xFF16B8A6), size: 22),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: titleColor,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      doctors,
                      style: TextStyle(color: subtitleColor, fontSize: 9),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
