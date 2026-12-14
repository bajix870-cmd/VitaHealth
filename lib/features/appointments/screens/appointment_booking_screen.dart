import 'package:flutter/material.dart';

import '../../billing/screens/billing_payment_screen.dart';

class AppointmentBookingScreen extends StatefulWidget {
  const AppointmentBookingScreen({super.key});

  @override
  State<AppointmentBookingScreen> createState() =>
      _AppointmentBookingScreenState();
}

class _AppointmentBookingScreenState extends State<AppointmentBookingScreen> {
  static const Color background = Color(0xFF0B1424);
  static const Color surface = Color(0xFF121D2F);
  static const Color teal = Color(0xFF16B8A6);
  static const Color muted = Color(0xFF8995A8);

  int selectedDay = 2;
  int selectedTime = 1;
  int selectedMode = 0;

  final reasonController = TextEditingController();
  final nameController = TextEditingController(text: 'Ali Mohammed');
  final emailController = TextEditingController(text: 'ali@example.com');
  final phoneController = TextEditingController();

  final List<Map<String, String>> days = [
    {'day': 'MON', 'date': '15'},
    {'day': 'TUE', 'date': '16'},
    {'day': 'WED', 'date': '17'},
    {'day': 'THU', 'date': '18'},
    {'day': 'FRI', 'date': '19'},
    {'day': 'SAT', 'date': '20'},
    {'day': 'SUN', 'date': '21'},
  ];

  final List<String> morningSlots = ['09:00 AM', '10:00 AM', '11:00 AM'];

  final List<String> afternoonSlots = ['01:00 PM', '02:30 PM', '03:30 PM'];

  final List<String> eveningSlots = ['04:30 PM', '05:30 PM', '06:30 PM'];

  final List<String> allSlots = [
    '09:00 AM',
    '10:00 AM',
    '11:00 AM',
    '01:00 PM',
    '02:30 PM',
    '03:30 PM',
    '04:30 PM',
    '05:30 PM',
    '06:30 PM',
  ];

  String get selectedTimeLabel => allSlots[selectedTime];

  String get selectedDayLabel {
    return '${days[selectedDay]['day']} ${days[selectedDay]['date']}, 2026';
  }

  @override
  void dispose() {
    reasonController.dispose();
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  void continueToPayment() {
    if (nameController.text.trim().isEmpty ||
        emailController.text.trim().isEmpty ||
        phoneController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please complete your patient information.'),
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const BillingPaymentScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [_buildHeader(), _buildStepper(), _buildPageContent()],
          ),
        ),
      ),
    );
  }

  // HEADER

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
      decoration: const BoxDecoration(
        color: surface,
        border: Border(bottom: BorderSide(color: Color(0xFF263449))),
      ),
      child: Row(
        children: [
          const Icon(Icons.monitor_heart_outlined, color: teal, size: 29),
          const SizedBox(width: 10),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'VitaHealth',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'VIRTUAL HOSPITAL',
                style: TextStyle(color: muted, fontSize: 9, letterSpacing: 1.4),
              ),
            ],
          ),
          const Spacer(),
          IconButton(
            onPressed: () => Navigator.maybePop(context),
            icon: const Icon(Icons.close, color: muted),
          ),
        ],
      ),
    );
  }

  // BOOKING STEPPER

  Widget _buildStepper() {
    final steps = [
      ('01', 'Appointment'),
      ('02', 'Confirmation'),
      ('03', 'Billing & Payment'),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
      child: Center(
        child: Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 12,
          runSpacing: 15,
          children: List.generate(steps.length, (index) {
            final isActive = index == 0;
            final isCompleted = index < 0;

            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: isActive || isCompleted ? teal : surface,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isActive || isCompleted
                          ? teal
                          : const Color(0xFF34445A),
                    ),
                  ),
                  child: Center(
                    child: Text(
                      isCompleted ? '✓' : steps[index].$1,
                      style: TextStyle(
                        color: isActive || isCompleted ? background : muted,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  steps[index].$2,
                  style: TextStyle(
                    color: isActive ? teal : muted,
                    fontSize: 12,
                    fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
                if (index != steps.length - 1)
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 12),
                    width: 35,
                    height: 1,
                    color: const Color(0xFF34445A),
                  ),
              ],
            );
          }),
        ),
      ),
    );
  }

  // PAGE CONTENT

  Widget _buildPageContent() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= 950;

        if (isDesktop) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 7, child: _buildBookingForm()),
                const SizedBox(width: 25),
                Expanded(flex: 4, child: _buildSummary()),
              ],
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          child: Column(
            children: [
              _buildBookingForm(),
              const SizedBox(height: 22),
              _buildSummary(),
            ],
          ),
        );
      },
    );
  }

  // BOOKING FORM

  Widget _buildBookingForm() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF263449)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Book Your Appointment',
            style: TextStyle(
              color: Colors.white,
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Choose your preferred date and consultation time.',
            style: TextStyle(color: muted, fontSize: 12),
          ),

          const SizedBox(height: 28),

          _sectionTitle('Select Appointment Date'),
          const SizedBox(height: 14),

          _buildDateSelector(),

          const SizedBox(height: 28),

          _sectionTitle('Available Time Slots'),
          const SizedBox(height: 17),

          _timeGroup('Morning', morningSlots),
          _timeGroup('Afternoon', afternoonSlots),
          _timeGroup('Evening', eveningSlots),

          const SizedBox(height: 25),

          _sectionTitle('Consultation Type'),
          const SizedBox(height: 14),

          Row(
            children: [
              Expanded(
                child: _modeCard(
                  title: 'Video Call',
                  subtitle: 'Face-to-face consultation',
                  icon: Icons.videocam_outlined,
                  index: 0,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _modeCard(
                  title: 'Audio Call',
                  subtitle: 'Voice consultation',
                  icon: Icons.call_outlined,
                  index: 1,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _modeCard(
                  title: 'Chat',
                  subtitle: 'Text consultation',
                  icon: Icons.chat_outlined,
                  index: 2,
                ),
              ),
            ],
          ),

          const SizedBox(height: 27),

          _sectionTitle('Reason for Consultation'),
          const SizedBox(height: 12),

          TextField(
            controller: reasonController,
            maxLines: 4,
            style: const TextStyle(color: Colors.white, fontSize: 13),
            decoration: _inputDecoration(
              hint: 'Describe your symptoms or reason for booking...',
            ),
          ),

          const SizedBox(height: 20),

          OutlinedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Medical record attachment will be available soon.',
                  ),
                ),
              );
            },
            icon: const Icon(Icons.attach_file, size: 18),
            label: const Text('Attach Medical Record'),
            style: OutlinedButton.styleFrom(
              foregroundColor: teal,
              side: const BorderSide(color: teal),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
            ),
          ),

          const SizedBox(height: 28),

          _sectionTitle('Patient Information'),
          const SizedBox(height: 15),

          _inputField(
            label: 'Full Name',
            controller: nameController,
            icon: Icons.person_outline,
          ),

          const SizedBox(height: 15),

          _inputField(
            label: 'Email Address',
            controller: emailController,
            icon: Icons.email_outlined,
          ),

          const SizedBox(height: 15),

          _inputField(
            label: 'Phone Number',
            controller: phoneController,
            icon: Icons.phone_outlined,
          ),
        ],
      ),
    );
  }

  // DATE SELECTOR

  Widget _buildDateSelector() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final itemWidth = (constraints.maxWidth - 36) / 4;

        return Wrap(
          spacing: 12,
          runSpacing: 12,
          children: List.generate(days.length, (index) {
            final isSelected = selectedDay == index;

            return InkWell(
              onTap: () {
                setState(() {
                  selectedDay = index;
                });
              },
              borderRadius: BorderRadius.circular(12),
              child: Container(
                width: itemWidth,
                padding: const EdgeInsets.symmetric(vertical: 15),
                decoration: BoxDecoration(
                  color: isSelected ? teal.withValues(alpha: 0.13) : background,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isSelected ? teal : const Color(0xFF34445A),
                  ),
                ),
                child: Column(
                  children: [
                    Text(
                      days[index]['day']!,
                      style: TextStyle(
                        color: isSelected ? teal : muted,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      days[index]['date']!,
                      style: TextStyle(
                        color: isSelected ? teal : Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        );
      },
    );
  }

  // TIME SLOTS

  Widget _timeGroup(String title, List<String> slots) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: muted,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: slots.map((slot) {
              final index = allSlots.indexOf(slot);
              final isSelected = selectedTime == index;

              return InkWell(
                onTap: () {
                  setState(() {
                    selectedTime = index;
                  });
                },
                borderRadius: BorderRadius.circular(9),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 11,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? teal.withValues(alpha: 0.15)
                        : background,
                    borderRadius: BorderRadius.circular(9),
                    border: Border.all(
                      color: isSelected ? teal : const Color(0xFF34445A),
                    ),
                  ),
                  child: Text(
                    slot,
                    style: TextStyle(
                      color: isSelected ? teal : Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  // CONSULTATION MODE

  Widget _modeCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required int index,
  }) {
    final isSelected = selectedMode == index;

    return InkWell(
      onTap: () {
        setState(() {
          selectedMode = index;
        });
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: isSelected ? teal.withValues(alpha: 0.1) : background,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? teal : const Color(0xFF34445A),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: isSelected ? teal : muted, size: 23),
            const SizedBox(height: 12),
            Text(
              title,
              style: TextStyle(
                color: isSelected ? teal : Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(subtitle, style: const TextStyle(color: muted, fontSize: 9)),
          ],
        ),
      ),
    );
  }

  // SUMMARY

  Widget _buildSummary() {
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
            'Appointment Summary',
            style: TextStyle(
              color: Colors.white,
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 22),

          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(13),
            ),
            child: const Row(
              children: [
                CircleAvatar(
                  radius: 27,
                  backgroundColor: Color(0xFF263449),
                  child: Icon(Icons.person, color: teal, size: 32),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Dr. Sarah Mansour',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Cardiologist',
                        style: TextStyle(color: muted, fontSize: 11),
                      ),
                      SizedBox(height: 6),
                      Text(
                        '★ 4.9  •  240+ Reviews',
                        style: TextStyle(color: teal, fontSize: 10),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 23),

          _summaryRow('Appointment Date', selectedDayLabel),
          _summaryRow('Time', selectedTimeLabel),
          _summaryRow(
            'Consultation',
            ['Video Call', 'Audio Call', 'Chat'][selectedMode],
          ),
          _summaryRow('Duration', '30 Minutes'),

          const Divider(color: Color(0xFF34445A), height: 30),

          _priceRow('Consultation Fee', '\$35.00'),
          _priceRow('Platform Fee', '\$0.00'),

          const Divider(color: Color(0xFF34445A), height: 30),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total Amount',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '\$35.00',
                style: const TextStyle(
                  color: teal,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 23),

          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              onPressed: continueToPayment,
              style: ElevatedButton.styleFrom(
                backgroundColor: teal,
                foregroundColor: background,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(11),
                ),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Continue to Payment',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(width: 9),
                  Icon(Icons.arrow_forward, size: 17),
                ],
              ),
            ),
          ),

          const SizedBox(height: 15),

          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.lock_outline, color: muted, size: 14),
              SizedBox(width: 6),
              Text(
                'Secure appointment booking',
                style: TextStyle(color: muted, fontSize: 10),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // REUSABLE WIDGETS

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 13,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _summaryRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 17),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(color: muted, fontSize: 11)),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _priceRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(color: muted, fontSize: 11)),
          Text(
            value,
            style: const TextStyle(color: Colors.white, fontSize: 11),
          ),
        ],
      ),
    );
  }

  Widget _inputField({
    required String label,
    required TextEditingController controller,
    required IconData icon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: muted, fontSize: 11)),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          style: const TextStyle(color: Colors.white, fontSize: 12),
          decoration: _inputDecoration(hint: label, icon: icon),
        ),
      ],
    );
  }

  InputDecoration _inputDecoration({required String hint, IconData? icon}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: muted, fontSize: 12),
      prefixIcon: icon == null ? null : Icon(icon, color: muted, size: 18),
      filled: true,
      fillColor: background,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(11),
        borderSide: const BorderSide(color: Color(0xFF34445A)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(11),
        borderSide: const BorderSide(color: Color(0xFF34445A)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(11),
        borderSide: const BorderSide(color: teal),
      ),
    );
  }
}
