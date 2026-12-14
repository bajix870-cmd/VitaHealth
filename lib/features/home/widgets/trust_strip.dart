import 'package:flutter/material.dart';

class TrustStrip extends StatelessWidget {
  const TrustStrip({super.key});

  static const List<Map<String, String>> statistics = [
    {'number': '350+', 'label': 'Verified doctors'},
    {'number': '24/7', 'label': 'Urgent care'},
    {'number': '12,000+', 'label': 'Patients served'},
    {'number': '100%', 'label': 'Private health records'},
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      color: isDark ? const Color(0xFF142235) : const Color(0xFFFFFFFF),
      padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 32),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final itemWidth = constraints.maxWidth / 4;

              return Wrap(
                alignment: WrapAlignment.center,
                children: statistics.map((stat) {
                  return SizedBox(
                    width: itemWidth,
                    child: _buildStatistic(
                      context,
                      stat['number']!,
                      stat['label']!,
                      isDark,
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildStatistic(
    BuildContext context,
    String number,
    String label,
    bool isDark,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        border: Border(
          right: BorderSide(
            color: isDark
                ? Colors.white.withValues(alpha: 0.06)
                : Colors.black.withValues(alpha: 0.06),
          ),
        ),
      ),
      child: Column(
        children: [
          Text(
            number,
            style: const TextStyle(
              color: Color(0xFF16B8A6),
              fontSize: 27,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 7),
          Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isDark ? const Color(0xFF9CAFC0) : const Color(0xFF64748B),
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}
