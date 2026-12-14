import 'package:flutter/material.dart';

import 'doctor_profile_screen.dart';

class DoctorsScreen extends StatefulWidget {
  const DoctorsScreen({super.key});

  @override
  State<DoctorsScreen> createState() => _DoctorsScreenState();
}

class _DoctorsScreenState extends State<DoctorsScreen> {
  final TextEditingController searchController = TextEditingController();

  String selectedSpecialty = 'All';

  static const Color teal = Color(0xFF16B8A6);

  static const List<Map<String, dynamic>> doctors = [
    {
      'name': 'Dr. Sarah Mansour',
      'specialty': 'Cardiology',
      'experience': 12,
      'rating': 4.9,
      'available': true,
      'icon': Icons.favorite_outline,
    },
    {
      'name': 'Dr. Michael Chen',
      'specialty': 'Neurology',
      'experience': 10,
      'rating': 4.8,
      'available': true,
      'icon': Icons.psychology_outlined,
    },
    {
      'name': 'Dr. Emily Wilson',
      'specialty': 'Pediatrics',
      'experience': 8,
      'rating': 5.0,
      'available': false,
      'icon': Icons.child_care_outlined,
    },
    {
      'name': 'Dr. James Anderson',
      'specialty': 'Orthopedics',
      'experience': 15,
      'rating': 4.9,
      'available': true,
      'icon': Icons.accessibility_new,
    },
    {
      'name': 'Dr. Olivia Martinez',
      'specialty': 'Dermatology',
      'experience': 9,
      'rating': 4.7,
      'available': true,
      'icon': Icons.face_outlined,
    },
    {
      'name': 'Dr. David Brown',
      'specialty': 'Oncology',
      'experience': 14,
      'rating': 4.9,
      'available': false,
      'icon': Icons.biotech_outlined,
    },
    {
      'name': 'Dr. Sophia Taylor',
      'specialty': 'Psychiatry',
      'experience': 11,
      'rating': 4.8,
      'available': true,
      'icon': Icons.psychology_alt_outlined,
    },
    {
      'name': 'Dr. Daniel White',
      'specialty': 'General Medicine',
      'experience': 7,
      'rating': 4.6,
      'available': true,
      'icon': Icons.medical_services_outlined,
    },
  ];

  static const List<String> specialties = [
    'All',
    'Cardiology',
    'Neurology',
    'Pediatrics',
    'Orthopedics',
    'Dermatology',
    'Oncology',
    'Psychiatry',
    'General Medicine',
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void openDoctorProfile() {
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => const DoctorProfileScreen()));
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final background = isDark
        ? const Color(0xFF0B1424)
        : const Color(0xFFF5F8FA);

    final titleColor = isDark ? Colors.white : const Color(0xFF142235);

    final subtitleColor = isDark
        ? const Color(0xFF9CAFC0)
        : const Color(0xFF64748B);

    final filteredDoctors = doctors.where((doctor) {
      final query = searchController.text.toLowerCase();

      final matchesSearch =
          doctor['name'].toString().toLowerCase().contains(query) ||
          doctor['specialty'].toString().toLowerCase().contains(query);

      final matchesSpecialty =
          selectedSpecialty == 'All' ||
          doctor['specialty'] == selectedSpecialty;

      return matchesSearch && matchesSpecialty;
    }).toList();

    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 45),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'OUR SPECIALISTS',
                    style: TextStyle(
                      color: teal,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Find Your Doctor',
                    style: TextStyle(
                      color: titleColor,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Connect with experienced medical professionals who care about your health.',
                    style: TextStyle(
                      color: subtitleColor,
                      fontSize: 14,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 35),

                  // Search
                  TextField(
                    controller: searchController,
                    onChanged: (_) => setState(() {}),
                    style: TextStyle(color: titleColor),
                    decoration: InputDecoration(
                      hintText: 'Search by doctor name or specialty...',
                      hintStyle: TextStyle(color: subtitleColor),
                      prefixIcon: const Icon(Icons.search, color: teal),
                      filled: true,
                      fillColor: isDark
                          ? const Color(0xFF121D2F)
                          : Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  Text(
                    'Filter by Specialty',
                    style: TextStyle(
                      color: titleColor,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 14),

                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: specialties.map((specialty) {
                      final isSelected = selectedSpecialty == specialty;

                      return ChoiceChip(
                        label: Text(specialty),
                        selected: isSelected,
                        onSelected: (_) {
                          setState(() {
                            selectedSpecialty = specialty;
                          });
                        },
                        selectedColor: teal,
                        backgroundColor: isDark
                            ? const Color(0xFF121D2F)
                            : Colors.white,
                        labelStyle: TextStyle(
                          color: isSelected ? Colors.white : subtitleColor,
                          fontSize: 11,
                          fontWeight: isSelected
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                        side: BorderSide.none,
                        showCheckmark: false,
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 30),

                  Text(
                    '${filteredDoctors.length} Doctors Found',
                    style: TextStyle(
                      color: titleColor,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  LayoutBuilder(
                    builder: (context, constraints) {
                      final columns = constraints.maxWidth >= 900
                          ? 3
                          : constraints.maxWidth >= 550
                          ? 2
                          : 1;

                      final cardWidth =
                          (constraints.maxWidth - (columns - 1) * 20) / columns;

                      return Wrap(
                        spacing: 20,
                        runSpacing: 20,
                        children: filteredDoctors.map((doctor) {
                          return SizedBox(
                            width: cardWidth,
                            child: _DoctorProfileCard(
                              doctor: doctor,
                              isDark: isDark,
                              onViewProfile: openDoctorProfile,
                            ),
                          );
                        }).toList(),
                      );
                    },
                  ),

                  if (filteredDoctors.isEmpty)
                    Padding(
                      padding: const EdgeInsets.all(40),
                      child: Center(
                        child: Text(
                          'No doctors found.',
                          style: TextStyle(color: subtitleColor),
                        ),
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

class _DoctorProfileCard extends StatelessWidget {
  static const Color teal = Color(0xFF16B8A6);
  final Map<String, dynamic> doctor;
  final bool isDark;
  final VoidCallback onViewProfile;

  const _DoctorProfileCard({
    required this.doctor,
    required this.isDark,
    required this.onViewProfile,
  });

  @override
  Widget build(BuildContext context) {
    final cardColor = isDark ? const Color(0xFF121D2F) : Colors.white;

    final titleColor = isDark ? Colors.white : const Color(0xFF142235);

    final subtitleColor = isDark
        ? const Color(0xFF9CAFC0)
        : const Color(0xFF64748B);

    final isAvailable = doctor['available'] as bool;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: teal.withValues(alpha: 0.12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 65,
                height: 65,
                decoration: BoxDecoration(
                  color: teal.withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(doctor['icon'] as IconData, color: teal, size: 30),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: isAvailable
                      ? const Color(0xFF16B87A).withValues(alpha: 0.12)
                      : Colors.orange.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  isAvailable ? 'Available' : 'Busy',
                  style: TextStyle(
                    color: isAvailable
                        ? const Color(0xFF16B87A)
                        : Colors.orange,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Text(
            doctor['name'] as String,
            style: TextStyle(
              color: titleColor,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 7),

          Text(
            doctor['specialty'] as String,
            style: const TextStyle(color: teal, fontSize: 13),
          ),

          const SizedBox(height: 18),

          Row(
            children: [
              const Icon(
                Icons.star_rounded,
                color: Color(0xFFFFB547),
                size: 18,
              ),
              const SizedBox(width: 5),
              Text(
                doctor['rating'].toString(),
                style: TextStyle(
                  color: titleColor,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              Icon(Icons.work_outline, color: subtitleColor, size: 16),
              const SizedBox(width: 5),
              Text(
                '${doctor['experience']} years',
                style: TextStyle(color: subtitleColor, fontSize: 11),
              ),
            ],
          ),

          const SizedBox(height: 22),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onViewProfile,
              style: ElevatedButton.styleFrom(
                backgroundColor: teal,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 13),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(9),
                ),
              ),
              child: const Text('View Profile', style: TextStyle(fontSize: 12)),
            ),
          ),
        ],
      ),
    );
  }
}
