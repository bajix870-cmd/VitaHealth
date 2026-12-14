import 'package:flutter/material.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  static const Color background = Color(0xFF0B1424);
  static const Color surface = Color(0xFF121D2F);
  static const Color teal = Color(0xFF16B8A6);
  static const Color muted = Color(0xFF91A0B5);
  static const Color border = Color(0xFF243247);

  int selectedIndex = 0;

  final List<Map<String, dynamic>> navigationItems = [
    {'title': 'Dashboard', 'icon': Icons.dashboard_outlined},
    {'title': 'Patients Management', 'icon': Icons.people_outline},
    {'title': 'Doctors Management', 'icon': Icons.medical_services_outlined},
    {'title': 'Appointments', 'icon': Icons.calendar_month_outlined},
    {'title': 'Departments', 'icon': Icons.apartment_outlined},
    {'title': 'Billing & Payments', 'icon': Icons.receipt_long_outlined},
    {'title': 'Reports & Analytics', 'icon': Icons.analytics_outlined},
    {'title': 'System Settings', 'icon': Icons.settings_outlined},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isDesktop = constraints.maxWidth >= 1050;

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
                            const SizedBox(height: 25),
                            _buildStatistics(),
                            const SizedBox(height: 28),
                            _buildChartsSection(isDesktop),
                            const SizedBox(height: 28),
                            _buildRecentAppointments(),
                            const SizedBox(height: 28),
                            _buildManagementSection(isDesktop),
                            const SizedBox(height: 28),
                            _buildSystemActivity(),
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
      width: 265,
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
                    'ADMIN PORTAL',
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
            'ADMINISTRATION',
            style: TextStyle(
              color: muted,
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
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
                        color: active ? teal : muted,
                        size: 19,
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
            'Administration Workspace',
            style: TextStyle(
              color: Colors.white,
              fontSize: 15,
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
              'AD',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          if (isDesktop) ...[
            const SizedBox(width: 10),
            const Text(
              'System Administrator',
              style: TextStyle(color: Colors.white, fontSize: 11),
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
          'Good Afternoon, Administrator',
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 8),
        Text(
          'Monitor hospital operations and manage your virtual healthcare system.',
          style: TextStyle(color: muted, fontSize: 12),
        ),
      ],
    );
  }

  // Statistics
  Widget _buildStatistics() {
    final stats = [
      {
        'title': 'Total Patients',
        'value': '12,480',
        'change': '+12.5%',
        'icon': Icons.people_outline,
        'color': teal,
      },
      {
        'title': 'Active Doctors',
        'value': '186',
        'change': '+8.2%',
        'icon': Icons.medical_services_outlined,
        'color': const Color(0xFF6EA8FE),
      },
      {
        'title': "Today's Appointments",
        'value': '324',
        'change': '+5.4%',
        'icon': Icons.calendar_month_outlined,
        'color': const Color(0xFFE5B85C),
      },
      {
        'title': 'Total Revenue',
        'value': '\$24,850',
        'change': '+18.7%',
        'icon': Icons.account_balance_wallet_outlined,
        'color': const Color(0xFF65C98A),
      },
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final count = constraints.maxWidth > 1100
            ? 4
            : constraints.maxWidth > 600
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
            childAspectRatio: count == 1 ? 3.2 : 1.75,
          ),
          itemBuilder: (context, index) {
            final stat = stats[index];

            return _statCard(
              title: stat['title'] as String,
              value: stat['value'] as String,
              change: stat['change'] as String,
              icon: stat['icon'] as IconData,
              color: stat['color'] as Color,
            );
          },
        );
      },
    );
  }

  Widget _statCard({
    required String title,
    required String value,
    required String change,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Icon(icon, color: color, size: 21),
              ),
              const Spacer(),
              Text(
                change,
                style: const TextStyle(
                  color: Color(0xFF65C98A),
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(title, style: const TextStyle(color: muted, fontSize: 10)),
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

  // Charts section
  Widget _buildChartsSection(bool isDesktop) {
    final revenue = _buildRevenueChart();
    final departments = _buildDepartmentChart();

    if (!isDesktop) {
      return Column(
        children: [revenue, const SizedBox(height: 16), departments],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 3, child: revenue),
        const SizedBox(width: 16),
        Expanded(flex: 2, child: departments),
      ],
    );
  }

  Widget _buildRevenueChart() {
    final values = [35.0, 48.0, 42.0, 65.0, 55.0, 78.0, 68.0];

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
          _sectionTitle(
            'Revenue Overview',
            trailing: const Text(
              'Last 7 days',
              style: TextStyle(color: muted, fontSize: 10),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            '\$8,420',
            style: TextStyle(
              color: Colors.white,
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 25),
          SizedBox(
            height: 155,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(values.length, (index) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      width: 22,
                      height: values[index] * 1.5,
                      decoration: BoxDecoration(
                        color: teal.withValues(alpha: index == 5 ? 1 : 0.45),
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(5),
                        ),
                      ),
                    ),
                    const SizedBox(height: 9),
                    Text(
                      ['M', 'T', 'W', 'T', 'F', 'S', 'S'][index],
                      style: const TextStyle(color: muted, fontSize: 9),
                    ),
                  ],
                );
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDepartmentChart() {
    final departments = [
      ['Cardiology', '32%', 0.32],
      ['Internal Medicine', '25%', 0.25],
      ['Pediatrics', '18%', 0.18],
      ['Dermatology', '15%', 0.15],
      ['Other', '10%', 0.10],
    ];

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
          _sectionTitle('Department Distribution'),
          const SizedBox(height: 24),
          ...departments.map((item) {
            final percentage = item[2] as double;

            return Padding(
              padding: const EdgeInsets.only(bottom: 17),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          item[0] as String,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                          ),
                        ),
                      ),
                      Text(
                        item[1] as String,
                        style: const TextStyle(color: muted, fontSize: 10),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: percentage,
                      minHeight: 7,
                      backgroundColor: const Color(0xFF253348),
                      valueColor: const AlwaysStoppedAnimation<Color>(teal),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  // Recent appointments
  Widget _buildRecentAppointments() {
    final appointments = [
      [
        'PT-1024',
        'James Wilson',
        'Dr. Sarah Mansour',
        'Cardiology',
        'Confirmed',
      ],
      ['PT-1025', 'Emily Carter', 'Dr. Ahmed Kareem', 'Neurology', 'Pending'],
      ['PT-1026', 'Daniel Brown', 'Dr. Lisa Morgan', 'Pediatrics', 'Completed'],
      [
        'PT-1027',
        'Olivia Davis',
        'Dr. Sarah Mansour',
        'Cardiology',
        'Confirmed',
      ],
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle(
          'Recent Appointments',
          trailing: TextButton(
            onPressed: () {},
            child: const Text(
              'View All',
              style: TextStyle(color: teal, fontSize: 11),
            ),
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
              columnSpacing: 28,
              columns: const [
                DataColumn(
                  label: Text(
                    'PATIENT ID',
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
                    'DOCTOR',
                    style: TextStyle(color: muted, fontSize: 10),
                  ),
                ),
                DataColumn(
                  label: Text(
                    'DEPARTMENT',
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
                final status = appointment[4];
                final statusColor = status == 'Confirmed'
                    ? teal
                    : status == 'Pending'
                    ? Colors.orangeAccent
                    : const Color(0xFF65C98A);

                return DataRow(
                  cells: [
                    DataCell(
                      Text(
                        appointment[0],
                        style: const TextStyle(color: muted, fontSize: 10),
                      ),
                    ),
                    DataCell(
                      Text(
                        appointment[1],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                        ),
                      ),
                    ),
                    DataCell(
                      Text(
                        appointment[2],
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                        ),
                      ),
                    ),
                    DataCell(
                      Text(
                        appointment[3],
                        style: const TextStyle(color: muted, fontSize: 10),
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

  // Management cards
  Widget _buildManagementSection(bool isDesktop) {
    final cards = [
      {
        'title': 'Patient Management',
        'subtitle': 'Manage patient profiles and medical records.',
        'icon': Icons.people_outline,
      },
      {
        'title': 'Doctor Management',
        'subtitle': 'Manage doctors, credentials and availability.',
        'icon': Icons.medical_services_outlined,
      },
      {
        'title': 'Department Management',
        'subtitle': 'Organize departments and specialties.',
        'icon': Icons.apartment_outlined,
      },
      {
        'title': 'Billing & Payments',
        'subtitle': 'Review transactions and invoices.',
        'icon': Icons.receipt_long_outlined,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle('System Management'),
        const SizedBox(height: 14),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: cards.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: isDesktop ? 2 : 1,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: isDesktop ? 3.2 : 3.5,
          ),
          itemBuilder: (context, index) {
            final card = cards[index];

            return Container(
              padding: const EdgeInsets.all(17),
              decoration: BoxDecoration(
                color: surface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: border),
              ),
              child: Row(
                children: [
                  Icon(card['icon'] as IconData, color: teal, size: 27),
                  const SizedBox(width: 14),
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
                            fontSize: 12,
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
                  const Icon(Icons.arrow_forward_ios, color: muted, size: 13),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  // System activity
  Widget _buildSystemActivity() {
    final activities = [
      ['New doctor account created', 'Dr. Lisa Morgan', '10 minutes ago'],
      ['Patient registration completed', 'PT-1028', '35 minutes ago'],
      ['Payment transaction processed', 'INV-2045', '1 hour ago'],
      ['Department information updated', 'Cardiology', '3 hours ago'],
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle('Recent System Activity'),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: border),
          ),
          child: Column(
            children: activities.map((activity) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Row(
                  children: [
                    const Icon(Icons.circle, color: teal, size: 9),
                    const SizedBox(width: 13),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            activity[0],
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            activity[1],
                            style: const TextStyle(color: muted, fontSize: 9),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      activity[2],
                      style: const TextStyle(color: muted, fontSize: 9),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
