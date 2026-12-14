import 'package:flutter/material.dart';

import '../../consultation/screens/consultation_room_screen.dart';

class PatientDashboardScreen extends StatefulWidget {
  const PatientDashboardScreen({super.key});

  @override
  State<PatientDashboardScreen> createState() => _PatientDashboardScreenState();
}

class _PatientDashboardScreenState extends State<PatientDashboardScreen> {
  int selectedIndex = 0;

  static const Color background = Color(0xFF0B1424);
  static const Color surface = Color(0xFF121D2F);
  static const Color teal = Color(0xFF16B8A6);
  static const Color muted = Color(0xFF91A0B5);

  final List<Map<String, dynamic>> navigationItems = [
    {'title': 'Dashboard', 'icon': Icons.dashboard_outlined},
    {'title': 'My Appointments', 'icon': Icons.calendar_month_outlined},
    {'title': 'Medical Records (EHR)', 'icon': Icons.folder_open_outlined},
    {'title': 'E-Prescriptions', 'icon': Icons.medication_outlined},
    {'title': 'Billing & Payments', 'icon': Icons.receipt_long_outlined},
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
          final isDesktop = constraints.maxWidth >= 950;

          return Row(
            children: [
              if (isDesktop) _buildSidebar(),
              Expanded(
                child: Column(
                  children: [
                    _buildTopBar(isDesktop),
                    Expanded(
                      child: SingleChildScrollView(
                        padding: EdgeInsets.all(isDesktop ? 30 : 18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildWelcomeSection(),
                            const SizedBox(height: 25),
                            _buildConsultationBanner(),
                            const SizedBox(height: 25),
                            _buildStatistics(),
                            const SizedBox(height: 30),
                            _buildSectionTitle('Your Health Overview'),
                            const SizedBox(height: 16),
                            _buildOverviewCards(isDesktop),
                            const SizedBox(height: 30),
                            _buildSectionTitle('Upcoming Appointments'),
                            const SizedBox(height: 16),
                            _buildAppointments(),
                            const SizedBox(height: 30),
                            _buildSectionTitle('Recent Activity'),
                            const SizedBox(height: 16),
                            _buildRecentActivity(),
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

  Widget _buildSidebar() {
    return Container(
      width: 255,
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
                    'PATIENT PORTAL',
                    style: TextStyle(color: muted, fontSize: 9),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 45),
          const Text(
            'MAIN MENU',
            style: TextStyle(
              color: muted,
              fontSize: 11,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 15),
          ...List.generate(navigationItems.length, (index) {
            final item = navigationItems[index];
            final isSelected = selectedIndex == index;

            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: InkWell(
                borderRadius: BorderRadius.circular(10),
                onTap: () {
                  setState(() => selectedIndex = index);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 13,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? teal.withValues(alpha: 0.15)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        item['icon'] as IconData,
                        color: isSelected ? teal : muted,
                        size: 20,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          item['title'] as String,
                          style: TextStyle(
                            color: isSelected ? teal : muted,
                            fontSize: 12,
                            fontWeight: isSelected
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
          const Spacer(),
          const Divider(color: Color(0xFF29364A)),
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

  Widget _buildTopBar(bool isDesktop) {
    return Container(
      height: 75,
      padding: EdgeInsets.symmetric(horizontal: isDesktop ? 30 : 18),
      decoration: const BoxDecoration(
        color: surface,
        border: Border(bottom: BorderSide(color: Color(0xFF29364A))),
      ),
      child: Row(
        children: [
          if (!isDesktop) const Icon(Icons.favorite, color: teal, size: 25),
          if (!isDesktop) const SizedBox(width: 10),
          const Text(
            'Patient Portal',
            style: TextStyle(
              color: Colors.white,
              fontSize: 17,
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
              'AM',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 10),
          if (isDesktop)
            const Text(
              'Ali Mohammed',
              style: TextStyle(color: Colors.white, fontSize: 12),
            ),
        ],
      ),
    );
  }

  Widget _buildWelcomeSection() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Welcome back, Ali Mohammed',
          style: TextStyle(
            color: Colors.white,
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 8),
        Text(
          'Here is your health overview and upcoming activities.',
          style: TextStyle(color: muted, fontSize: 13),
        ),
      ],
    );
  }

  Widget _buildConsultationBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF126F69), Color(0xFF104B55)],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        runSpacing: 18,
        children: [
          const SizedBox(
            width: 300,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.videocam, color: Colors.white, size: 20),
                    SizedBox(width: 8),
                    Text(
                      'UPCOMING CONSULTATION',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 14),
                Text(
                  'Dr. Sarah Mansour',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Cardiologist  •  Today, 05:30 PM',
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
          ElevatedButton.icon(
            onPressed: openConsultationRoom,
            icon: const Icon(Icons.video_call),
            label: const Text('Join Consultation'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xFF126F69),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatistics() {
    final stats = [
      {
        'title': 'Upcoming Appointments',
        'value': '02',
        'icon': Icons.calendar_month_outlined,
      },
      {
        'title': 'Medical Records',
        'value': '06',
        'icon': Icons.folder_open_outlined,
      },
      {
        'title': 'Active Prescriptions',
        'value': '02',
        'icon': Icons.medication_outlined,
      },
      {
        'title': 'Total Spent',
        'value': '\$110',
        'icon': Icons.account_balance_wallet_outlined,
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
            );
          },
        );
      },
    );
  }

  Widget _statCard(String title, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFF243247)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: teal.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: teal, size: 22),
          ),
          const SizedBox(width: 14),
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
                Text(title, style: const TextStyle(color: muted, fontSize: 11)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildOverviewCards(bool isDesktop) {
    final cards = [
      {
        'title': 'My Appointments',
        'subtitle': 'View and manage your consultations.',
        'icon': Icons.calendar_month_outlined,
      },
      {
        'title': 'E-Prescriptions',
        'subtitle': 'Access your active prescriptions.',
        'icon': Icons.medication_outlined,
      },
      {
        'title': 'Medical Records',
        'subtitle': 'Review your health records securely.',
        'icon': Icons.folder_shared_outlined,
      },
      {
        'title': 'Billing & Payments',
        'subtitle': 'Track invoices and payment history.',
        'icon': Icons.receipt_long_outlined,
      },
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final count = constraints.maxWidth > 800 ? 2 : 1;

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: cards.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: count,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: count == 2 ? 3.2 : 3.5,
          ),
          itemBuilder: (context, index) {
            final card = cards[index];

            return Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: surface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: const Color(0xFF243247)),
              ),
              child: Row(
                children: [
                  Icon(card['icon'] as IconData, color: teal, size: 28),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          card['title'] as String,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          card['subtitle'] as String,
                          style: const TextStyle(color: muted, fontSize: 10),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios, color: muted, size: 14),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildAppointments() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFF243247)),
      ),
      child: Column(
        children: [
          _appointmentRow(
            'Dr. Sarah Mansour',
            'Cardiology',
            'Today • 05:30 PM',
            Icons.videocam_outlined,
            'Confirmed',
          ),
          const Divider(color: Color(0xFF29364A), height: 28),
          _appointmentRow(
            'Dr. Ahmed Kareem',
            'Internal Medicine',
            'Dec 18 • 11:00 AM',
            Icons.video_call_outlined,
            'Confirmed',
          ),
        ],
      ),
    );
  }

  Widget _appointmentRow(
    String name,
    String specialty,
    String date,
    IconData icon,
    String status,
  ) {
    return Row(
      children: [
        CircleAvatar(
          radius: 22,
          backgroundColor: teal.withValues(alpha: 0.15),
          child: Icon(icon, color: teal),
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
                '$specialty • $date',
                style: const TextStyle(color: muted, fontSize: 10),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: teal.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            status,
            style: const TextStyle(color: teal, fontSize: 10),
          ),
        ),
      ],
    );
  }

  Widget _buildRecentActivity() {
    final activities = [
      {
        'title': 'New medical record added',
        'date': 'Yesterday',
        'icon': Icons.description_outlined,
      },
      {
        'title': 'Prescription renewed',
        'date': 'Dec 12, 2026',
        'icon': Icons.medication_outlined,
      },
      {
        'title': 'Payment completed',
        'date': 'Dec 10, 2026',
        'icon': Icons.payment_outlined,
      },
    ];

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFF243247)),
      ),
      child: Column(
        children: activities.map((activity) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              children: [
                Icon(activity['icon'] as IconData, color: teal, size: 21),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    activity['title'] as String,
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
                Text(
                  activity['date'] as String,
                  style: const TextStyle(color: muted, fontSize: 10),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}
