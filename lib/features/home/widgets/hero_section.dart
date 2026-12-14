import 'package:flutter/material.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    const teal = Color(0xFF16B8A6);
    const darkBackground = Color(0xFF174D43);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 55),
      decoration: BoxDecoration(
        color: isDark ? darkBackground : const Color(0xFFE1F5F1),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Row(
            children: [
              // Left content
              Expanded(
                flex: 6,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF142235) : Colors.white,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const Text(
                        '●  Virtual care, made easy',
                        style: TextStyle(color: teal, fontSize: 11),
                      ),
                    ),

                    const SizedBox(height: 24),

                    Text(
                      'Expert care, wherever life takes you.',
                      style: TextStyle(
                        color: isDark ? Colors.white : const Color(0xFF142235),
                        fontSize: 38,
                        fontWeight: FontWeight.bold,
                        height: 1.25,
                      ),
                    ),

                    const SizedBox(height: 16),

                    Text(
                      'Connect with trusted specialists, book appointments, '
                      'and get the care you need — all from home.',
                      style: TextStyle(
                        color: isDark
                            ? const Color(0xFFB8D0CA)
                            : const Color(0xFF526174),
                        fontSize: 14,
                        height: 1.7,
                      ),
                    ),

                    const SizedBox(height: 28),

                    Wrap(
                      spacing: 14,
                      runSpacing: 12,
                      children: [
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: teal,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 18,
                            ),
                          ),
                          child: const Text('Book an Appointment'),
                        ),

                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFE7194B),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 18,
                            ),
                          ),
                          child: const Text('Urgent Care 24/7'),
                        ),
                      ],
                    ),

                    const SizedBox(height: 22),

                    // Search field
                    Container(
                      height: 58,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF142235) : Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.search,
                            color: isDark ? Colors.white70 : Colors.grey,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: TextField(
                              style: TextStyle(
                                color: isDark ? Colors.white : Colors.black87,
                              ),
                              decoration: InputDecoration(
                                hintText: 'Search by doctor or specialty',
                                hintStyle: TextStyle(
                                  color: isDark ? Colors.white54 : Colors.grey,
                                  fontSize: 12,
                                ),
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: teal,
                              foregroundColor: Colors.white,
                            ),
                            child: const Text('Search'),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      'Popular: Cardiology · Pediatrics · Dermatology',
                      style: TextStyle(
                        color: isDark ? Colors.white54 : Colors.grey,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 55),

              // Right illustration placeholder
              Expanded(
                flex: 4,
                child: Container(
                  height: 340,
                  decoration: BoxDecoration(
                    color: isDark
                        ? const Color(0xFF20594E)
                        : const Color(0xFFC9EDE5),
                    borderRadius: BorderRadius.circular(28),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        width: 190,
                        height: 190,
                        decoration: BoxDecoration(
                          color: teal.withValues(alpha: 0.12),
                          shape: BoxShape.circle,
                        ),
                      ),

                      const Icon(
                        Icons.medical_services_outlined,
                        size: 125,
                        color: teal,
                      ),

                      Positioned(
                        top: 28,
                        right: 15,
                        child: _infoBadge(
                          Icons.star,
                          '4.9',
                          'Top-rated specialists',
                        ),
                      ),

                      Positioned(
                        bottom: 25,
                        left: 15,
                        child: _infoBadge(
                          Icons.circle,
                          'Available today',
                          'Next slot: 4:30 PM',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoBadge(IconData icon, String title, String subtitle) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF142235),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: const Color(0xFF16B8A6), size: 14),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                subtitle,
                style: const TextStyle(color: Colors.white60, fontSize: 9),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
