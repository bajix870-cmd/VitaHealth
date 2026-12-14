import 'package:flutter/material.dart';

import '../../consultation/screens/consultation_room_screen.dart';

class DoctorDashboardScreen extends StatefulWidget {
  const DoctorDashboardScreen({super.key});

  @override
  State<DoctorDashboardScreen> createState() => _DoctorDashboardScreenState();
}

class _DoctorDashboardScreenState extends State<DoctorDashboardScreen> {
  static const Color background = Color(0xFF0B1424);
  static const Color surface = Color(0xFF121D2F);
  static const Color teal = Color(0xFF16B8A6);
  static const Color muted = Color(0xFF91A0B5);
  static const Color border = Color(0xFF243247);

  int selectedIndex = 0;

  final List<Map<String, dynamic>> navigationItems = [
    {'title': 'Dashboard', 'icon': Icons.dashboard_outlined},
    {'title': 'Appointments & Schedule', 'icon': Icons.calendar_month_outlined},
    {'title': 'Urgent Care Queue', 'icon': Icons.emergency_outlined},
    {'title': 'Patient Records (EHR)', 'icon': Icons.folder_open_outlined},
    {'title': 'E-Prescriptions', 'icon': Icons.medication_outlined},
    {'title': 'Availability & Hours', 'icon': Icons.access_time_outlined},
    {'title': 'Profile Settings', 'icon': Icons.person_outline},
  ];

  void openConsultationRoom() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ConsultationRoomScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isDesktop = constraints.maxWidth >= 1000;

          return Row(
            children: [
              if (isDesktop) _buildSidebar(),
              Expanded(
                child: Column(
                  children: [
                    _buildTopBar(isDesktop),
                    Expanded(
                      child: SingleChildScrollView(
                        padding: EdgeInsets.all(isDesktop ? 28 : 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildWelcome(),
                            const SizedBox(height: 24),
                            _buildStatistics(),
                            const SizedBox(height: 28),
                            _buildUrgentQueue(),
                            const SizedBox(height: 28),
                            _buildSchedule(),
                            const SizedBox(height: 28),
                            _buildPatientRecords(),
                            const SizedBox(height: 28),
                            _buildPrescriptionAndAvailability(isDesktop),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  // Sidebar
  Widget _buildSidebar() {
    return Container(
      width: 260,
      color: surface,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.favorite, color: teal, size: 30),
              const SizedBox(width: 10),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'VitaHealth',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'DOCTOR PORTAL',
                    style: TextStyle(
                      color: muted,
                      fontSize: 9,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 42),
          const Text(
            'WORKSPACE',
            style: TextStyle(
              color: muted,
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.3,
            ),
          ),
          const SizedBox(height: 15),
          ...List.generate(navigationItems.length, (index) {
            final item = navigationItems[index];
            final active = selectedIndex == index;

            return Padding(
              padding: const EdgeInsets.only(bottom: 7),
              child: InkWell(
                borderRadius: BorderRadius.circular(10),
                onTap: () => setState(() => selectedIndex = index),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 13,
                  ),
                  decoration: BoxDecoration(
                    color: active
                        ? teal.withValues(alpha: 0.14)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        item['icon'] as IconData,
                        size: 19,
                        color: active ? teal : muted,
                      ),
                      const SizedBox(width: 11),
                      Expanded(
                        child: Text(
                          item['title'] as String,
                          style: TextStyle(
                            color: active ? teal : muted,
                            fontSize: 11,
                            fontWeight: active
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                      ),
                      if (index == 2)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.redAccent,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Text(
                            '2',
                            style: TextStyle(color: Colors.white, fontSize: 9),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            );
          }),
          const Spacer(),
          const Divider(color: border),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.logout, color: Colors.redAccent),
            title: const Text(
              'Logout',
              style: TextStyle(color: Colors.redAccent, fontSize: 13),
            ),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Logout is not connected yet.')),
              );
            },
          ),
        ],
      ),
    );
  }

  // Top bar
  Widget _buildTopBar(bool isDesktop) {
    return Container(
      height: 75,
      padding: EdgeInsets.symmetric(horizontal: isDesktop ? 28 : 16),
      decoration: const BoxDecoration(
        color: surface,
        border: Border(bottom: BorderSide(color: border)),
      ),
      child: Row(
        children: [
          if (!isDesktop) const Icon(Icons.favorite, color: teal, size: 24),
          if (!isDesktop) const SizedBox(width: 10),
          const Text(
            'Doctor Workspace',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Spacer(),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none, color: Colors.white),
          ),
          const SizedBox(width: 8),
          const CircleAvatar(
            radius: 19,
            backgroundColor: Color(0xFF1D766F),
            child: Text(
              'SM',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          if (isDesktop) ...[
            const SizedBox(width: 10),
            const Text(
              'Dr. Sarah Mansour',
              style: TextStyle(color: Colors.white, fontSize: 12),
            ),
          ],
        ],
      ),
    );
  }

  // Welcome
  Widget _buildWelcome() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Good Afternoon, Dr. Sarah Mansour',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 8),
        Text(
          'Here is your clinical overview for today.',
          style: TextStyle(color: muted, fontSize: 13),
        ),
      ],
    );
  }

  // Statistics
  Widget _buildStatistics() {
    final stats = [
      {
        'title': "Today's Appointments",
        'value': '08',
        'icon': Icons.calendar_month_outlined,
        'color': teal,
      },
      {
        'title': 'Urgent Care Waiting',
        'value': '02',
        'icon': Icons.emergency_outlined,
        'color': Colors.redAccent,
      },
      {
        'title': 'Completed Today',
        'value': '05',
        'icon': Icons.task_alt_outlined,
        'color': const Color(0xFF65C98A),
      },
      {
        'title': 'Pending Prescriptions',
        'value': '01',
        'icon': Icons.medication_outlined,
        'color': const Color(0xFFE5B85C),
      },
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final count = constraints.maxWidth > 1000
            ? 4
            : constraints.maxWidth > 550
            ? 2
            : 1;

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: stats.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: count,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: count == 1 ? 3.2 : 1.8,
          ),
          itemBuilder: (context, index) {
            final stat = stats[index];

            return _statCard(
              stat['title'] as String,
              stat['value'] as String,
              stat['icon'] as IconData,
              stat['color'] as Color,
            );
          },
        );
      },
    );
  }

  Widget _statCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: border),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(title, style: const TextStyle(color: muted, fontSize: 10)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Section title
  Widget _sectionTitle(String title, {Widget? trailing}) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        if (trailing != null) trailing,
      ],
    );
  }

  // Urgent queue
  Widget _buildUrgentQueue() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle(
          'Urgent Care Queue',
          trailing: TextButton(
            onPressed: () {},
            child: const Text(
              'View All',
              style: TextStyle(color: teal, fontSize: 11),
            ),
          ),
        ),
        const SizedBox(height: 14),
        _queueCard(
          name: 'James Wilson',
          issue: 'Chest discomfort',
          waiting: 'Waiting 8 min',
          priority: 'HIGH PRIORITY',
        ),
        const SizedBox(height: 10),
        _queueCard(
          name: 'Emily Carter',
          issue: 'Severe headache',
          waiting: 'Waiting 4 min',
          priority: 'URGENT',
        ),
      ],
    );
  }

  Widget _queueCard({
    required String name,
    required String issue,
    required String waiting,
    required String priority,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: const Color(0xFF633C48)),
      ),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        runSpacing: 12,
        children: [
          SizedBox(
            width: 230,
            child: Row(
              children: [
                const CircleAvatar(
                  backgroundColor: Color(0xFF3B2938),
                  child: Icon(Icons.person_outline, color: Colors.redAccent),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        issue,
                        style: const TextStyle(color: muted, fontSize: 11),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        waiting,
                        style: const TextStyle(
                          color: Colors.orangeAccent,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.redAccent.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  priority,
                  style: const TextStyle(
                    color: Colors.redAccent,
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              ElevatedButton(
                onPressed: openConsultationRoom,
                style: ElevatedButton.styleFrom(
                  backgroundColor: teal,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
                child: const Text(
                  'Accept & Join',
                  style: TextStyle(fontSize: 10),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Today's schedule
  Widget _buildSchedule() {
    final appointments = [
      ['09:00 AM', 'Michael Brown', 'Cardiology', 'Completed'],
      ['10:30 AM', 'Sophia Davis', 'Follow-up', 'Completed'],
      ['11:30 AM', 'Daniel Wilson', 'Cardiology', 'In Progress'],
      ['01:00 PM', 'Olivia Martin', 'Consultation', 'Upcoming'],
      ['02:30 PM', 'Noah Taylor', 'Cardiology', 'Upcoming'],
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle(
          "Today's Schedule",
          trailing: const Text(
            'December 14, 2026',
            style: TextStyle(color: muted, fontSize: 10),
          ),
        ),
        const SizedBox(height: 14),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: border),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              headingRowColor: WidgetStateProperty.all(const Color(0xFF19283C)),
              columnSpacing: 35,
              columns: const [
                DataColumn(
                  label: Text(
                    'TIME',
                    style: TextStyle(color: muted, fontSize: 10),
                  ),
                ),
                DataColumn(
                  label: Text(
                    'PATIENT',
                    style: TextStyle(color: muted, fontSize: 10),
                  ),
                ),
                DataColumn(
                  label: Text(
                    'TYPE',
                    style: TextStyle(color: muted, fontSize: 10),
                  ),
                ),
                DataColumn(
                  label: Text(
                    'STATUS',
                    style: TextStyle(color: muted, fontSize: 10),
                  ),
                ),
              ],
              rows: appointments.map((appointment) {
                final status = appointment[3];
                final statusColor = status == 'Completed'
                    ? const Color(0xFF65C98A)
                    : status == 'In Progress'
                    ? teal
                    : Colors.orangeAccent;

                return DataRow(
                  cells: [
                    DataCell(
                      Text(
                        appointment[0],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                        ),
                      ),
                    ),
                    DataCell(
                      Text(
                        appointment[1],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                        ),
                      ),
                    ),
                    DataCell(
                      Text(
                        appointment[2],
                        style: const TextStyle(color: muted, fontSize: 11),
                      ),
                    ),
                    DataCell(
                      Text(
                        status,
                        style: TextStyle(color: statusColor, fontSize: 10),
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }

  // Patient records
  Widget _buildPatientRecords() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle(
          'Active Patient EHR & Notes',
          trailing: TextButton(
            onPressed: () {},
            child: const Text(
              'Open Records',
              style: TextStyle(color: teal, fontSize: 11),
            ),
          ),
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: border),
          ),
          child: Column(
            children: [
              _patientRecord(
                'Michael Brown',
                'PT-2026-001',
                'Cardiology follow-up',
                'Last visit: Dec 10, 2026',
              ),
              const Divider(color: border, height: 25),
              _patientRecord(
                'Sophia Davis',
                'PT-2026-014',
                'Blood pressure monitoring',
                'Last visit: Dec 08, 2026',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _patientRecord(String name, String id, String note, String lastVisit) {
    return Row(
      children: [
        const CircleAvatar(
          backgroundColor: Color(0xFF243A50),
          child: Icon(Icons.person_outline, color: teal),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '$id • $note',
                style: const TextStyle(color: muted, fontSize: 10),
              ),
              const SizedBox(height: 4),
              Text(
                lastVisit,
                style: const TextStyle(color: muted, fontSize: 9),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(Icons.arrow_forward_ios, color: muted, size: 14),
        ),
      ],
    );
  }

  // Prescription and availability
  Widget _buildPrescriptionAndAvailability(bool isDesktop) {
    final prescription = _buildPrescriptionCard();
    final availability = _buildAvailabilityCard();

    if (!isDesktop) {
      return Column(
        children: [prescription, const SizedBox(height: 16), availability],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: prescription),
        const SizedBox(width: 16),
        Expanded(child: availability),
      ],
    );
  }

  Widget _buildPrescriptionCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.medication_outlined, color: teal, size: 26),
          const SizedBox(height: 13),
          const Text(
            'Issue E-Prescription',
            style: TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 7),
          const Text(
            'Create and manage digital prescriptions for your patients.',
            style: TextStyle(color: muted, fontSize: 11),
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.add, size: 17),
              label: const Text('Create Prescription'),
              style: OutlinedButton.styleFrom(
                foregroundColor: teal,
                side: const BorderSide(color: teal),
                padding: const EdgeInsets.symmetric(vertical: 13),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAvailabilityCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.access_time, color: teal, size: 23),
              SizedBox(width: 10),
              Text(
                'Availability & Hours',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          _availabilityRow('Monday – Friday', '09:00 AM – 04:00 PM'),
          const SizedBox(height: 12),
          _availabilityRow('Saturday', '10:00 AM – 02:00 PM'),
          const SizedBox(height: 12),
          _availabilityRow('Sunday', 'Unavailable'),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                foregroundColor: teal,
                side: const BorderSide(color: teal),
              ),
              child: const Text('Manage Availability'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _availabilityRow(String day, String hours) {
    return Row(
      children: [
        Expanded(
          child: Text(day, style: const TextStyle(color: muted, fontSize: 10)),
        ),
        Text(hours, style: const TextStyle(color: Colors.white, fontSize: 10)),
      ],
    );
  }
}
