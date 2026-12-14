import 'package:flutter/material.dart';

import '../../../shared/widgets/app_navigation_bar.dart';
import '../../appointments/screens/appointment_booking_screen.dart';

class DoctorProfileScreen extends StatefulWidget {
  const DoctorProfileScreen({super.key});

  @override
  State<DoctorProfileScreen> createState() => _DoctorProfileScreenState();
}

class _DoctorProfileScreenState extends State<DoctorProfileScreen> {
  static const Color background = Color(0xFF0B1424);
  static const Color surface = Color(0xFF121D2F);
  static const Color teal = Color(0xFF0E8B7B);
  static const Color muted = Color(0xFF94A3B8);

  int selectedDay = 0;
  int selectedTime = 1;

  final List<String> days = [
    'MON\n16',
    'TUE\n17',
    'WED\n18',
    'THU\n19',
    'FRI\n20',
    'SAT\n21',
  ];

  final List<String> times = [
    '09:00 AM',
    '10:30 AM',
    '11:30 AM',
    '01:00 PM',
    '03:30 PM',
    '05:00 PM',
  ];

  void openAppointmentBooking() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AppointmentBookingScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: Column(
        children: [
          AppNavigationBar(
            selectedIndex: 2,
            onItemSelected: (_) {},
            onLoginPressed: () {},
            onUrgentCarePressed: () {},
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 25),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1250),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildBreadcrumb(),
                      const SizedBox(height: 25),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final wide = constraints.maxWidth >= 850;

                          if (wide) {
                            return Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 65,
                                  child: _buildDoctorInformation(),
                                ),
                                const SizedBox(width: 25),
                                Expanded(flex: 35, child: _buildBookingCard()),
                              ],
                            );
                          }

                          return Column(
                            children: [
                              _buildDoctorInformation(),
                              const SizedBox(height: 25),
                              _buildBookingCard(),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBreadcrumb() {
    return const Row(
      children: [
        Text('Home', style: TextStyle(color: muted, fontSize: 13)),
        Icon(Icons.chevron_right, color: muted, size: 17),
        Text('Doctors', style: TextStyle(color: muted, fontSize: 13)),
        Icon(Icons.chevron_right, color: muted, size: 17),
        Text('Dr. Sarah Mansour', style: TextStyle(color: teal, fontSize: 13)),
      ],
    );
  }

  Widget _buildDoctorInformation() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildDoctorHeader(),
        const SizedBox(height: 25),
        _buildSection(
          title: 'About Dr. Sarah',
          child: const Text(
            'Dr. Sarah Mansour is a highly experienced cardiologist '
            'dedicated to providing comprehensive cardiovascular care. '
            'She focuses on preventive cardiology, heart health, and '
            'personalized treatment plans for every patient.',
            style: TextStyle(color: muted, fontSize: 14, height: 1.8),
          ),
        ),
        const SizedBox(height: 20),
        _buildSection(
          title: 'Education & Certifications',
          child: Column(
            children: [
              _infoRow(
                Icons.school_outlined,
                'MD in Cardiology',
                'University of Baghdad',
              ),
              _infoRow(
                Icons.verified_outlined,
                'Board Certified Cardiologist',
                'Medical Specialization',
              ),
              _infoRow(
                Icons.workspace_premium_outlined,
                'Advanced Cardiac Care',
                'Professional Certification',
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        _buildSection(
          title: 'Areas of Expertise',
          child: Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              'Heart Disease',
              'Hypertension',
              'ECG Analysis',
              'Preventive Cardiology',
              'Cardiac Consultation',
            ].map(_expertiseChip).toList(),
          ),
        ),
        const SizedBox(height: 20),
        _buildReviews(),
      ],
    );
  }

  Widget _buildDoctorHeader() {
    return Container(
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF263449)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 105,
                height: 105,
                decoration: BoxDecoration(
                  color: const Color(0xFF20394A),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Icon(Icons.person, color: teal, size: 65),
              ),
              const SizedBox(width: 20),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 8,
                      children: [
                        Text(
                          'Dr. Sarah Mansour',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 23,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Icon(Icons.verified, color: teal, size: 20),
                      ],
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Cardiologist',
                      style: TextStyle(color: teal, fontSize: 15),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Senior Consultant • Heart Specialist',
                      style: TextStyle(color: muted, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 25),
          const Divider(color: Color(0xFF263449)),
          const SizedBox(height: 20),
          const Wrap(
            spacing: 30,
            runSpacing: 20,
            children: [
              _DoctorMetric(
                icon: Icons.work_outline,
                value: '12+ Years',
                label: 'Experience',
              ),
              _DoctorMetric(
                icon: Icons.star,
                value: '4.9 / 5',
                label: 'Rating',
              ),
              _DoctorMetric(
                icon: Icons.rate_review_outlined,
                value: '240+',
                label: 'Reviews',
              ),
              _DoctorMetric(
                icon: Icons.language,
                value: 'Arabic, English',
                label: 'Languages',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBookingCard() {
    return Container(
      padding: const EdgeInsets.all(23),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF263449)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Book Virtual Consultation',
            style: TextStyle(
              color: Colors.white,
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 18),
          const Row(
            children: [
              Text(
                '\$35',
                style: TextStyle(
                  color: teal,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(width: 7),
              Text('/ session', style: TextStyle(color: muted)),
            ],
          ),
          const SizedBox(height: 25),
          const Text(
            'Select Date',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: List.generate(days.length, (index) {
              final selected = selectedDay == index;

              return GestureDetector(
                onTap: () {
                  setState(() => selectedDay = index);
                },
                child: Container(
                  width: 65,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: selected ? teal.withValues(alpha: 0.2) : background,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: selected ? teal : const Color(0xFF263449),
                    ),
                  ),
                  child: Text(
                    days[index],
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: selected ? teal : muted,
                      fontSize: 12,
                      height: 1.5,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 25),
          const Text(
            'Available Time Slots',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 10,
            children: List.generate(times.length, (index) {
              final selected = selectedTime == index;

              return GestureDetector(
                onTap: () {
                  setState(() => selectedTime = index);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 11,
                  ),
                  decoration: BoxDecoration(
                    color: selected ? teal : background,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: selected ? teal : const Color(0xFF263449),
                    ),
                  ),
                  child: Text(
                    times[index],
                    style: TextStyle(
                      color: selected ? Colors.white : muted,
                      fontSize: 12,
                    ),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 25),
          const Divider(color: Color(0xFF263449)),
          const SizedBox(height: 15),
          const Row(
            children: [
              Icon(Icons.videocam_outlined, color: teal),
              SizedBox(width: 10),
              Text(
                'Virtual Video Consultation',
                style: TextStyle(color: muted, fontSize: 13),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: openAppointmentBooking,
              style: ElevatedButton.styleFrom(
                backgroundColor: teal,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'Book Appointment',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Center(
            child: Text(
              'Secure booking • Flexible scheduling',
              style: TextStyle(color: muted, fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection({required String title, required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(23),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF263449)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 18),
          child,
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 17),
      child: Row(
        children: [
          Icon(icon, color: teal, size: 23),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  subtitle,
                  style: const TextStyle(color: muted, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _expertiseChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
      decoration: BoxDecoration(
        color: teal.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: teal.withValues(alpha: 0.35)),
      ),
      child: Text(text, style: const TextStyle(color: teal, fontSize: 12)),
    );
  }

  Widget _buildReviews() {
    return _buildSection(
      title: 'Patient Reviews',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Text(
                '4.9',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 35,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '★★★★★',
                    style: TextStyle(color: Color(0xFFFFC857), fontSize: 20),
                  ),
                  Text(
                    'Based on 240+ reviews',
                    style: TextStyle(color: muted, fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 20),
          _reviewItem(
            'Ali Mohammed',
            'Excellent doctor. Very professional and helpful.',
            '5.0',
          ),
          _reviewItem(
            'Noor Ahmed',
            'Clear explanation and great consultation experience.',
            '4.9',
          ),
        ],
      ),
    );
  }

  Widget _reviewItem(String name, String comment, String rating) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 15),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Color(0xFF263449))),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const Icon(Icons.star, color: Color(0xFFFFC857), size: 16),
              const SizedBox(width: 4),
              Text(rating, style: const TextStyle(color: muted)),
            ],
          ),
          const SizedBox(height: 8),
          Text(comment, style: const TextStyle(color: muted, fontSize: 13)),
        ],
      ),
    );
  }
}

class _DoctorMetric extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _DoctorMetric({
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: const Color(0xFF0E8B7B), size: 21),
        const SizedBox(width: 9),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(color: Color(0xFF94A3B8), fontSize: 11),
            ),
          ],
        ),
      ],
    );
  }
}
