import 'package:flutter/material.dart';

import '../../doctors/screens/doctor_profile_screen.dart';
import '../../appointments/screens/appointment_booking_screen.dart';

class DepartmentsScreen extends StatefulWidget {
  const DepartmentsScreen({super.key});

  @override
  State<DepartmentsScreen> createState() => _DepartmentsScreenState();
}

class _DepartmentsScreenState extends State<DepartmentsScreen> {
  static const Color teal = Color(0xFF16B8A6);
  static const Color background = Color(0xFF0B1424);
  static const Color surface = Color(0xFF121D2F);
  static const Color muted = Color(0xFF9CAFC0);

  final TextEditingController searchController = TextEditingController();

  String selectedFilter = 'All';
  String selectedDepartment = 'All Departments';

  static const List<Map<String, dynamic>> departments = [
    {
      'name': 'Cardiology',
      'description': 'Heart and cardiovascular care',
      'icon': Icons.favorite_outline,
      'doctors': 12,
    },
    {
      'name': 'Neurology',
      'description': 'Brain and nervous system',
      'icon': Icons.psychology_outlined,
      'doctors': 8,
    },
    {
      'name': 'Pediatrics',
      'description': 'Healthcare for children',
      'icon': Icons.child_care_outlined,
      'doctors': 10,
    },
    {
      'name': 'Dermatology',
      'description': 'Skin, hair and nail care',
      'icon': Icons.face_outlined,
      'doctors': 6,
    },
    {
      'name': 'Orthopedics',
      'description': 'Bones, joints and muscles',
      'icon': Icons.accessibility_new,
      'doctors': 9,
    },
    {
      'name': 'Psychiatry',
      'description': 'Mental health and wellness',
      'icon': Icons.psychology_alt_outlined,
      'doctors': 6,
    },
    {
      'name': 'Gynecology',
      'description': 'Women’s healthcare',
      'icon': Icons.health_and_safety_outlined,
      'doctors': 8,
    },
    {
      'name': 'Ophthalmology',
      'description': 'Eye and vision care',
      'icon': Icons.visibility_outlined,
      'doctors': 5,
    },
    {
      'name': 'Oncology',
      'description': 'Cancer care and treatment',
      'icon': Icons.biotech_outlined,
      'doctors': 7,
    },
    {
      'name': 'Endocrinology',
      'description': 'Hormones and metabolism',
      'icon': Icons.monitor_heart_outlined,
      'doctors': 4,
    },
    {
      'name': 'Urology',
      'description': 'Urinary system healthcare',
      'icon': Icons.medical_services_outlined,
      'doctors': 5,
    },
    {
      'name': 'General Medicine',
      'description': 'Primary healthcare services',
      'icon': Icons.local_hospital_outlined,
      'doctors': 11,
    },
  ];

  static const List<Map<String, dynamic>> doctors = [
    {
      'name': 'Dr. Sarah Mansour',
      'specialty': 'Cardiology',
      'rating': 4.9,
      'reviews': 240,
      'fee': 35,
      'available': true,
      'time': 'Today, 5:30 PM',
      'initials': 'SM',
    },
    {
      'name': 'Dr. Ahmed Hassan',
      'specialty': 'Neurology',
      'rating': 4.8,
      'reviews': 186,
      'fee': 40,
      'available': true,
      'time': 'Today, 6:00 PM',
      'initials': 'AH',
    },
    {
      'name': 'Dr. Noor Ali',
      'specialty': 'Pediatrics',
      'rating': 4.9,
      'reviews': 152,
      'fee': 30,
      'available': false,
      'time': 'Tomorrow, 10:00 AM',
      'initials': 'NA',
    },
    {
      'name': 'Dr. Omar Khalid',
      'specialty': 'Dermatology',
      'rating': 4.7,
      'reviews': 98,
      'fee': 25,
      'available': true,
      'time': 'Today, 7:00 PM',
      'initials': 'OK',
    },
    {
      'name': 'Dr. Lina Mohammed',
      'specialty': 'Cardiology',
      'rating': 5.0,
      'reviews': 205,
      'fee': 45,
      'available': true,
      'time': 'Today, 8:00 PM',
      'initials': 'LM',
    },
    {
      'name': 'Dr. Youssef Karim',
      'specialty': 'Orthopedics',
      'rating': 4.8,
      'reviews': 120,
      'fee': 35,
      'available': false,
      'time': 'Tomorrow, 11:30 AM',
      'initials': 'YK',
    },
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void openAppointmentBooking() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AppointmentBookingScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final query = searchController.text.toLowerCase();

    final filteredDepartments = departments.where((department) {
      return department['name'].toString().toLowerCase().contains(query);
    }).toList();

    final filteredDoctors = doctors.where((doctor) {
      final matchesSearch =
          doctor['name'].toString().toLowerCase().contains(query) ||
          doctor['specialty'].toString().toLowerCase().contains(query);

      final matchesDepartment =
          selectedDepartment == 'All Departments' ||
          doctor['specialty'] == selectedDepartment;

      final matchesFilter = switch (selectedFilter) {
        'Available Today' => doctor['available'] == true,
        'Top Rated' => (doctor['rating'] as double) >= 4.9,
        'Lowest Fee' => (doctor['fee'] as int) <= 35,
        _ => true,
      };

      return matchesSearch && matchesDepartment && matchesFilter;
    }).toList();

    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 35),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Text(
                        'Home',
                        style: TextStyle(color: muted, fontSize: 12),
                      ),
                      Icon(Icons.chevron_right, color: muted, size: 16),
                      Text(
                        'Medical Departments',
                        style: TextStyle(color: teal, fontSize: 12),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  const Text(
                    'FIND YOUR SPECIALIST',
                    style: TextStyle(
                      color: teal,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    'Medical Departments',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    'Explore our medical specialties and connect with '
                    'experienced healthcare professionals.',
                    style: TextStyle(color: muted, fontSize: 14, height: 1.6),
                  ),

                  const SizedBox(height: 30),

                  TextField(
                    controller: searchController,
                    onChanged: (_) => setState(() {}),
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Search doctors or medical specialties...',
                      hintStyle: const TextStyle(color: muted),
                      prefixIcon: const Icon(Icons.search, color: teal),
                      filled: true,
                      fillColor: surface,
                      contentPadding: const EdgeInsets.symmetric(
                        vertical: 19,
                        horizontal: 18,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 38),

                  _SectionHeading(
                    title: 'Explore Specialties',
                    subtitle:
                        'Choose a department to find the right specialist.',
                  ),

                  const SizedBox(height: 22),

                  LayoutBuilder(
                    builder: (context, constraints) {
                      final columns = constraints.maxWidth >= 950
                          ? 4
                          : constraints.maxWidth >= 600
                          ? 2
                          : 1;

                      final width =
                          (constraints.maxWidth - (columns - 1) * 16) / columns;

                      return Wrap(
                        spacing: 16,
                        runSpacing: 16,
                        children: filteredDepartments.map((department) {
                          final isSelected =
                              selectedDepartment == department['name'];

                          return SizedBox(
                            width: width,
                            child: _DepartmentCard(
                              department: department,
                              isSelected: isSelected,
                              onTap: () {
                                setState(() {
                                  selectedDepartment = isSelected
                                      ? 'All Departments'
                                      : department['name'] as String;
                                });
                              },
                            ),
                          );
                        }).toList(),
                      );
                    },
                  ),

                  if (filteredDepartments.isEmpty)
                    const Padding(
                      padding: EdgeInsets.all(25),
                      child: Center(
                        child: Text(
                          'No departments found.',
                          style: TextStyle(color: muted),
                        ),
                      ),
                    ),

                  const SizedBox(height: 45),

                  _SectionHeading(
                    title: 'Our Medical Specialists',
                    subtitle:
                        'Browse available doctors and book your consultation.',
                  ),

                  const SizedBox(height: 22),

                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children:
                        [
                          'All',
                          'Available Today',
                          'Top Rated',
                          'Lowest Fee',
                        ].map((filter) {
                          final selected = selectedFilter == filter;

                          return ChoiceChip(
                            label: Text(filter),
                            selected: selected,
                            onSelected: (_) {
                              setState(() {
                                selectedFilter = filter;
                              });
                            },
                            selectedColor: teal.withValues(alpha: 0.2),
                            backgroundColor: surface,
                            labelStyle: TextStyle(
                              color: selected ? teal : muted,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                            side: BorderSide(
                              color: selected ? teal : Colors.white12,
                            ),
                            showCheckmark: false,
                          );
                        }).toList(),
                  ),

                  const SizedBox(height: 22),

                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      color: surface,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.white12),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: selectedDepartment,
                        isExpanded: true,
                        dropdownColor: surface,
                        iconEnabledColor: teal,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                        ),
                        items:
                            [
                              'All Departments',
                              ...departments.map(
                                (department) => department['name'] as String,
                              ),
                            ].map((name) {
                              return DropdownMenuItem(
                                value: name,
                                child: Text(name),
                              );
                            }).toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setState(() {
                              selectedDepartment = value;
                            });
                          }
                        },
                      ),
                    ),
                  ),

                  const SizedBox(height: 22),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Doctor Results',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '${filteredDoctors.length} doctors found',
                        style: const TextStyle(color: muted, fontSize: 12),
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  LayoutBuilder(
                    builder: (context, constraints) {
                      final columns = constraints.maxWidth >= 850 ? 2 : 1;

                      final width =
                          (constraints.maxWidth - (columns - 1) * 18) / columns;

                      return Wrap(
                        spacing: 18,
                        runSpacing: 18,
                        children: filteredDoctors.map((doctor) {
                          return SizedBox(
                            width: width,
                            child: _DoctorCard(
                              doctor: doctor,
                              onViewProfile: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const DoctorProfileScreen(),
                                  ),
                                );
                              },
                              onBookNow: openAppointmentBooking,
                            ),
                          );
                        }).toList(),
                      );
                    },
                  ),

                  if (filteredDoctors.isEmpty)
                    const Padding(
                      padding: EdgeInsets.all(30),
                      child: Center(
                        child: Text(
                          'No doctors match your search or filters.',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: muted),
                        ),
                      ),
                    ),

                  const SizedBox(height: 45),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  final String title;
  final String subtitle;

  const _SectionHeading({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 21,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 7),
        Text(
          subtitle,
          style: const TextStyle(color: Color(0xFF9CAFC0), fontSize: 12),
        ),
      ],
    );
  }
}

class _DepartmentCard extends StatelessWidget {
  final Map<String, dynamic> department;
  final bool isSelected;
  final VoidCallback onTap;

  const _DepartmentCard({
    required this.department,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.all(19),
        decoration: BoxDecoration(
          color: const Color(0xFF121D2F),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF16B8A6)
                : Colors.white.withValues(alpha: 0.06),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 45,
              height: 45,
              decoration: BoxDecoration(
                color: const Color(0xFF16B8A6).withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(11),
              ),
              child: Icon(
                department['icon'] as IconData,
                color: const Color(0xFF16B8A6),
                size: 23,
              ),
            ),
            const SizedBox(height: 15),
            Text(
              department['name'] as String,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 7),
            Text(
              department['description'] as String,
              style: const TextStyle(
                color: Color(0xFF9CAFC0),
                fontSize: 11,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${department['doctors']} Doctors',
                  style: const TextStyle(
                    color: Color(0xFF16B8A6),
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_rounded,
                  color: Color(0xFF16B8A6),
                  size: 17,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DoctorCard extends StatelessWidget {
  final Map<String, dynamic> doctor;
  final VoidCallback onViewProfile;
  final VoidCallback onBookNow;

  const _DoctorCard({
    required this.doctor,
    required this.onViewProfile,
    required this.onBookNow,
  });

  @override
  Widget build(BuildContext context) {
    final isAvailable = doctor['available'] as bool;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF121D2F),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 27,
                backgroundColor: const Color(0xFF16B8A6)
                    .withValues(alpha: 0.15),
                child: Text(
                  doctor['initials'] as String,
                  style: const TextStyle(
                    color: Color(0xFF16B8A6),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      doctor['name'] as String,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      doctor['specialty'] as String,
                      style: const TextStyle(
                        color: Color(0xFF16B8A6),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.verified, color: Color(0xFF16B8A6), size: 19),
            ],
          ),

          const SizedBox(height: 18),

          Row(
            children: [
              const Icon(Icons.star, color: Color(0xFFFFC857), size: 17),
              const SizedBox(width: 5),
              Text(
                '${doctor['rating']}',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
              const SizedBox(width: 5),
              Text(
                '(${doctor['reviews']} reviews)',
                style: const TextStyle(color: Color(0xFF9CAFC0), fontSize: 11),
              ),
              const Spacer(),
              Text(
                '\$${doctor['fee']} / session',
                style: const TextStyle(
                  color: Color(0xFF16B8A6),
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 15),

          Row(
            children: [
              Icon(
                Icons.circle,
                size: 8,
                color: isAvailable ? const Color(0xFF16B8A6) : Colors.orange,
              ),
              const SizedBox(width: 7),
              Expanded(
                child: Text(
                  isAvailable
                      ? 'Available • ${doctor['time']}'
                      : 'Next available • ${doctor['time']}',
                  style: const TextStyle(
                    color: Color(0xFF9CAFC0),
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: onViewProfile,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF16B8A6),
                    side: const BorderSide(color: Color(0xFF16B8A6)),
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(9),
                    ),
                  ),
                  child: const Text(
                    'View Profile',
                    style: TextStyle(fontSize: 11),
                  ),
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: ElevatedButton(
                  onPressed: isAvailable ? onBookNow : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF16B8A6),
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: Colors.white12,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(9),
                    ),
                  ),
                  child: const Text('Book Now', style: TextStyle(fontSize: 11)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
