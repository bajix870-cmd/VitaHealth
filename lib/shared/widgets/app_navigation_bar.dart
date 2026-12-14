import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

class AppNavigationBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onItemSelected;
  final VoidCallback onLoginPressed;
  final VoidCallback onUrgentCarePressed;

  const AppNavigationBar({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
    required this.onLoginPressed,
    required this.onUrgentCarePressed,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final backgroundColor = isDark ? const Color(0xFF142235) : Colors.white;

    final textColor = isDark
        ? const Color(0xFFB7C3D1)
        : const Color(0xFF526174);

    const teal = Color(0xFF16B8A6);

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;

        final compact = width < 700;
        final medium = width >= 700 && width < 1100;

        return Container(
          height: 82,
          padding: EdgeInsets.symmetric(
            horizontal: compact
                ? 12
                : medium
                ? 20
                : 40,
          ),
          decoration: BoxDecoration(
            color: backgroundColor,
            border: Border(
              bottom: BorderSide(color: teal.withValues(alpha: 0.15)),
            ),
          ),
          child: Row(
            children: [
              _buildLogo(isDark, textColor, teal),

              const SizedBox(width: 12),

              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _navItem('Home', 0, teal, textColor, medium),
                      _navItem(
                        'Medical Departments',
                        1,
                        teal,
                        textColor,
                        medium,
                      ),
                      _navItem('Doctors', 2, teal, textColor, medium),
                      _navItem('About Us', 3, teal, textColor, medium),
                    ],
                  ),
                ),
              ),

              _themeButton(isDark, textColor),

              if (!compact) ...[
                const SizedBox(width: 6),
                OutlinedButton(
                  onPressed: onLoginPressed,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: teal,
                    side: BorderSide(color: teal.withValues(alpha: 0.2)),
                    padding: EdgeInsets.symmetric(
                      horizontal: medium ? 10 : 18,
                      vertical: 14,
                    ),
                  ),
                  child: const Text('Login / Register'),
                ),
              ],

              if (!compact) ...[
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: onUrgentCarePressed,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE7194B),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    padding: EdgeInsets.symmetric(
                      horizontal: medium ? 12 : 22,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(7),
                    ),
                  ),
                  child: const Text(
                    'Urgent Care 24/7',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
                  ),
                ),
              ],

              if (compact)
                PopupMenuButton<int>(
                  icon: Icon(Icons.more_vert, color: textColor),
                  onSelected: (value) {
                    if (value == 4) onLoginPressed();
                    if (value == 5) onUrgentCarePressed();
                  },
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: 4,
                      child: Text('Login / Register'),
                    ),
                    const PopupMenuItem(
                      value: 5,
                      child: Text('Urgent Care 24/7'),
                    ),
                  ],
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLogo(bool isDark, Color textColor, Color teal) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: teal.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(11),
          ),
          child: Icon(Icons.monitor_heart_outlined, color: teal, size: 25),
        ),
        const SizedBox(width: 10),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'VitaHealth',
              style: TextStyle(
                color: isDark ? Colors.white : const Color(0xFF142235),
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'VIRTUAL HOSPITAL',
              style: TextStyle(color: textColor, fontSize: 8, letterSpacing: 1),
            ),
          ],
        ),
      ],
    );
  }

  Widget _themeButton(bool isDark, Color textColor) {
    return IconButton(
      tooltip: 'Switch theme',
      onPressed: AppTheme.toggleTheme,
      icon: Icon(
        isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
        color: textColor,
      ),
    );
  }

  Widget _navItem(
    String title,
    int index,
    Color teal,
    Color textColor,
    bool medium,
  ) {
    final isSelected = selectedIndex == index;

    return InkWell(
      onTap: () => onItemSelected(index),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: medium ? 7 : 12),
        padding: const EdgeInsets.symmetric(horizontal: 3),
        height: 82,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isSelected ? teal : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: Text(
          title,
          maxLines: 1,
          softWrap: false,
          style: TextStyle(
            color: isSelected ? teal : textColor,
            fontSize: medium ? 11 : 12,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }
}
