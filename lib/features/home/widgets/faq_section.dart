import 'package:flutter/material.dart';

class FaqSection extends StatelessWidget {
  const FaqSection({super.key});

  static const List<Map<String, String>> questions = [
    {
      'question': 'How can I book an appointment?',
      'answer': 'Browse our medical departments, select your preferred doctor, and choose an available appointment time.',
    },
    {
      'question': 'Can I consult with doctors online?',
      'answer': 'Yes. VitaHealth supports virtual consultations, allowing you to connect with doctors remotely.',
    },
    {
      'question': 'How do I access my medical records?',
      'answer': 'You can access your medical records through your personal account after signing in.',
    },
    {
      'question': 'Can I cancel or reschedule an appointment?',
      'answer':
          'Yes. You can manage your upcoming appointments from your account.',
    },
    {
      'question': 'Is my personal health information secure?',
      'answer': 'VitaHealth is designed with patient privacy and secure handling of health information in mind.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final background = isDark
        ? const Color(0xFF142235)
        : const Color(0xFFEFF5F7);

    final cardColor = isDark ? const Color(0xFF1A2B3D) : Colors.white;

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
          constraints: const BoxConstraints(maxWidth: 900),
          child: Column(
            children: [
              const Text(
                'NEED HELP?',
                style: TextStyle(
                  color: Color(0xFF16B8A6),
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'Frequently Asked Questions',
                style: TextStyle(
                  color: titleColor,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                'Find answers to common questions about VitaHealth.',
                style: TextStyle(color: subtitleColor, fontSize: 13),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),

              ...questions.map((item) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Material(
                    color: cardColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(
                        color: const Color(0xFF16B8A6).withValues(alpha: 0.12),
                      ),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Theme(
                      data: Theme.of(context)
                          .copyWith(dividerColor: Colors.transparent),
                      child: ExpansionTile(
                        tilePadding: const EdgeInsets.symmetric(
                          horizontal: 22,
                          vertical: 5,
                        ),
                        childrenPadding: const EdgeInsets.fromLTRB(
                          22,
                          0,
                          22,
                          20,
                        ),
                        iconColor: const Color(0xFF16B8A6),
                        collapsedIconColor: subtitleColor,
                        title: Text(
                          item['question']!,
                          style: TextStyle(
                            color: titleColor,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              item['answer']!,
                              style: TextStyle(
                                color: subtitleColor,
                                fontSize: 13,
                                height: 1.7,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
