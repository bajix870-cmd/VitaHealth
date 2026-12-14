import 'package:flutter/material.dart';

import '../../consultation/screens/consultation_room_screen.dart';

class UrgentCareScreen extends StatefulWidget {
  const UrgentCareScreen({super.key});

  @override
  State<UrgentCareScreen> createState() => _UrgentCareScreenState();
}

class _UrgentCareScreenState extends State<UrgentCareScreen> {
  static const Color background = Color(0xFF0B1424);
  static const Color surface = Color(0xFF121D2F);
  static const Color teal = Color(0xFF16B8A6);
  static const Color muted = Color(0xFF8995A8);
  static const Color urgentRed = Color(0xFFE05252);

  final TextEditingController symptomsController = TextEditingController();

  String selectedSymptom = 'Headache';
  String selectedDuration = 'Today';
  String selectedMode = 'Video Consultation';

  final List<String> symptoms = [
    'Headache',
    'Fever',
    'Chest Pain',
    'Breathing Issues',
    'Stomach Pain',
    'Dizziness',
    'Other',
  ];

  final List<String> durations = [
    'Just Started',
    'Today',
    '2–3 Days',
    'More Than a Week',
  ];

  @override
  void dispose() {
    symptomsController.dispose();
    super.dispose();
  }

  void showNotice(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message), backgroundColor: surface));
  }

  // Start urgent consultation
  void startUrgentConsultation() {
    if (selectedSymptom == 'Other' && symptomsController.text.trim().isEmpty) {
      showNotice('Please describe your symptoms first.');
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const ConsultationRoomScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildEmergencyBanner(),
            _buildHeroSection(),
            _buildMainContent(),
            _buildEmergencyNotice(),
          ],
        ),
      ),
    );
  }

  Widget _buildEmergencyBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 13),
      color: const Color(0xFF3A202B),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.warning_amber_rounded, color: urgentRed, size: 20),
          SizedBox(width: 10),
          Flexible(
            child: Text(
              'For life-threatening emergencies, contact your local emergency services immediately.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeroSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 45, 24, 30),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: teal.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: teal.withValues(alpha: 0.3)),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.circle, color: teal, size: 9),
                SizedBox(width: 8),
                Text(
                  'DOCTORS AVAILABLE NOW',
                  style: TextStyle(
                    color: teal,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            '24/7 Instant Urgent Care',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 34,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            'Get immediate medical attention from qualified healthcare professionals, anytime and anywhere.',
            textAlign: TextAlign.center,
            style: TextStyle(color: muted, fontSize: 14, height: 1.7),
          ),
        ],
      ),
    );
  }

  Widget _buildMainContent() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= 950;

        if (isDesktop) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 7, child: _buildSymptomForm()),
                const SizedBox(width: 25),
                Expanded(flex: 4, child: _buildConsultationSummary()),
              ],
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          child: Column(
            children: [
              _buildSymptomForm(),
              const SizedBox(height: 22),
              _buildConsultationSummary(),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSymptomForm() {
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
            'Tell Us What You Are Experiencing',
            style: TextStyle(
              color: Colors.white,
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Select your primary symptom to help us find the right specialist.',
            style: TextStyle(color: muted, fontSize: 12, height: 1.6),
          ),
          const SizedBox(height: 25),
          _sectionTitle('Select Your Symptoms'),
          const SizedBox(height: 14),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: symptoms.map((symptom) {
              final isSelected = selectedSymptom == symptom;

              return ChoiceChip(
                label: Text(symptom),
                selected: isSelected,
                onSelected: (_) {
                  setState(() {
                    selectedSymptom = symptom;
                  });
                },
                selectedColor: teal.withValues(alpha: 0.2),
                backgroundColor: background,
                side: BorderSide(
                  color: isSelected ? teal : const Color(0xFF34445A),
                ),
                labelStyle: TextStyle(
                  color: isSelected ? teal : Colors.white,
                  fontSize: 12,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 25),
          _sectionTitle('Describe Your Condition'),
          const SizedBox(height: 12),
          TextField(
            controller: symptomsController,
            maxLines: 4,
            style: const TextStyle(color: Colors.white, fontSize: 13),
            decoration: InputDecoration(
              hintText:
                  'Describe your symptoms and any additional information...',
              hintStyle: const TextStyle(color: muted, fontSize: 12),
              filled: true,
              fillColor: background,
              contentPadding: const EdgeInsets.all(15),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFF34445A)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFF34445A)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: teal),
              ),
            ),
          ),
          const SizedBox(height: 25),
          _sectionTitle('How Long Have You Had These Symptoms?'),
          const SizedBox(height: 12),
          Wrap(
            spacing: 9,
            runSpacing: 9,
            children: durations.map((duration) {
              final isSelected = selectedDuration == duration;

              return ChoiceChip(
                label: Text(duration),
                selected: isSelected,
                onSelected: (_) {
                  setState(() {
                    selectedDuration = duration;
                  });
                },
                selectedColor: teal.withValues(alpha: 0.2),
                backgroundColor: background,
                side: BorderSide(
                  color: isSelected ? teal : const Color(0xFF34445A),
                ),
                labelStyle: TextStyle(
                  color: isSelected ? teal : Colors.white,
                  fontSize: 11,
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 25),
          _sectionTitle('Preferred Consultation Method'),
          const SizedBox(height: 13),
          Row(
            children: [
              Expanded(
                child: _modeCard(
                  title: 'Video Consultation',
                  subtitle: 'Face-to-face with a doctor',
                  icon: Icons.videocam_outlined,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _modeCard(
                  title: 'Audio Consultation',
                  subtitle: 'Voice call with a doctor',
                  icon: Icons.call_outlined,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: teal.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: teal.withValues(alpha: 0.2)),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.info_outline, color: teal, size: 20),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Your symptoms will be reviewed to help direct you to an appropriate healthcare professional.',
                    style: TextStyle(color: muted, fontSize: 11, height: 1.6),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 13,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _modeCard({
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    final isSelected = selectedMode == title;

    return InkWell(
      onTap: () {
        setState(() {
          selectedMode = title;
        });
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(14),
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
            Icon(icon, color: isSelected ? teal : muted, size: 24),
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
            Text(subtitle, style: const TextStyle(color: muted, fontSize: 10)),
          ],
        ),
      ),
    );
  }

  Widget _buildConsultationSummary() {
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
            'Urgent Consultation',
            style: TextStyle(
              color: Colors.white,
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(13),
            ),
            child: const Row(
              children: [
                CircleAvatar(
                  radius: 25,
                  backgroundColor: Color(0xFF263449),
                  child: Icon(
                    Icons.medical_services_outlined,
                    color: teal,
                    size: 25,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'On-Call Medical Team',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text(
                        'Available 24 hours a day',
                        style: TextStyle(color: muted, fontSize: 10),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.circle, color: teal, size: 9),
              ],
            ),
          ),
          const SizedBox(height: 22),
          _summaryRow('Service', 'Urgent Care'),
          _summaryRow('Symptom', selectedSymptom),
          _summaryRow('Duration', selectedDuration),
          _summaryRow('Method', selectedMode),
          const Divider(color: Color(0xFF34445A), height: 30),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Consultation Fee',
                style: TextStyle(color: muted, fontSize: 12),
              ),
              Text(
                '\$45.00',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton.icon(
              onPressed: startUrgentConsultation,
              icon: const Icon(Icons.video_call_outlined, size: 21),
              label: const Text(
                'Request Urgent Consultation',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: urgentRed,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(11),
                ),
              ),
            ),
          ),
          const SizedBox(height: 15),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.lock_outline, color: muted, size: 13),
              SizedBox(width: 6),
              Text(
                'Your medical information remains private.',
                style: TextStyle(color: muted, fontSize: 10),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(color: muted, fontSize: 12)),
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

  Widget _buildEmergencyNotice() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(25, 30, 25, 35),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF321F2A),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: urgentRed.withValues(alpha: 0.3)),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.health_and_safety_outlined, color: urgentRed, size: 24),
          SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Important Medical Notice',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 7),
                Text(
                  'Virtual urgent care is not a replacement for emergency medical services. If you are experiencing a life-threatening condition, seek immediate in-person emergency care.',
                  style: TextStyle(color: muted, fontSize: 11, height: 1.6),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
