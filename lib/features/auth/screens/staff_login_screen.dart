import 'package:flutter/material.dart';
import 'package:vita_health/features/doctor_dashboard/screens/doctor_dashboard_screen.dart';
import 'package:vita_health/features/admin_dashboard/screens/admin_dashboard_screen.dart';

class StaffLoginScreen extends StatefulWidget {
  const StaffLoginScreen({super.key});

  @override
  State<StaffLoginScreen> createState() => _StaffLoginScreenState();
}

class _StaffLoginScreenState extends State<StaffLoginScreen> {
  static const Color background = Color(0xFF0B1424);
  static const Color surface = Color(0xFF121D2F);
  static const Color teal = Color(0xFF0E8B7B);
  static const Color muted = Color(0xFF94A3B8);

  bool isDoctor = true;
  bool obscurePassword = true;
  bool rememberMe = false;

  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  // Navigate according to selected staff role
  void signIn() {
    if (emailController.text.trim().isEmpty ||
        passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your email and password.')),
      );
      return;
    }

    if (isDoctor) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const DoctorDashboardScreen()),
      );
    } else {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const AdminDashboardScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(top: 0, left: 0, right: 0, child: _header()),
            Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 90,
                ),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 460),
                  child: _loginCard(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Header
  Widget _header() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
      child: Row(
        children: [
          const Icon(
            Icons.monitor_heart_outlined,
            color: Color(0xFF16B8A6),
            size: 30,
          ),
          const SizedBox(width: 10),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'VitaHealth',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              Text(
                'STAFF PORTAL',
                style: TextStyle(color: muted, fontSize: 9, letterSpacing: 1.5),
              ),
            ],
          ),
          const Spacer(),
          TextButton.icon(
            onPressed: () => Navigator.of(context).maybePop(),
            icon: const Icon(Icons.arrow_back, size: 16),
            label: const Text('Back to Patient Login'),
            style: TextButton.styleFrom(foregroundColor: muted),
          ),
        ],
      ),
    );
  }

  // Login Card
  Widget _loginCard() {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFF334155).withValues(alpha: 0.6),
        ),
      ),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 65,
                height: 65,
                decoration: BoxDecoration(
                  color: teal.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.lock_outline,
                  color: Color(0xFF16B8A6),
                  size: 30,
                ),
              ),
            ),

            const SizedBox(height: 22),

            const Center(
              child: Text(
                'AUTHORIZED STAFF ONLY',
                style: TextStyle(
                  color: Color(0xFF16B8A6),
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
            ),

            const SizedBox(height: 12),

            const Center(
              child: Text(
                'Staff Portal Login',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 10),

            const Center(
              child: Text(
                'Sign in using your authorized staff credentials.',
                textAlign: TextAlign.center,
                style: TextStyle(color: muted, fontSize: 12),
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              'Select Account Type',
              style: TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 10),

            Row(
              children: [
                Expanded(
                  child: _roleButton(
                    title: 'Doctor',
                    icon: Icons.medical_services_outlined,
                    selected: isDoctor,
                    onTap: () {
                      setState(() {
                        isDoctor = true;
                      });
                    },
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: _roleButton(
                    title: 'Administrator',
                    icon: Icons.admin_panel_settings_outlined,
                    selected: !isDoctor,
                    onTap: () {
                      setState(() {
                        isDoctor = false;
                      });
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 25),

            _field(
              label: 'Work Email / Staff ID',
              hint: 'Enter your work email or ID',
              icon: Icons.badge_outlined,
              controller: emailController,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'This field is required';
                }
                return null;
              },
            ),

            const SizedBox(height: 20),

            _field(
              label: 'Password',
              hint: 'Enter your password',
              icon: Icons.lock_outline,
              controller: passwordController,
              obscureText: obscurePassword,
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    obscurePassword = !obscurePassword;
                  });
                },
                icon: Icon(
                  obscurePassword
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  color: muted,
                  size: 19,
                ),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please enter your password';
                }
                return null;
              },
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                Checkbox(
                  value: rememberMe,
                  activeColor: teal,
                  onChanged: (value) {
                    setState(() {
                      rememberMe = value ?? false;
                    });
                  },
                ),

                const Text(
                  'Keep me signed in',
                  style: TextStyle(color: muted, fontSize: 11),
                ),

                const Spacer(),

                TextButton(
                  onPressed: () {},
                  child: const Text(
                    'Reset Credentials',
                    style: TextStyle(color: Color(0xFF16B8A6), fontSize: 11),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            SizedBox(
              width: double.infinity,
              height: 51,
              child: ElevatedButton(
                onPressed: signIn,
                style: ElevatedButton.styleFrom(
                  backgroundColor: teal,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(9),
                  ),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Sign In to Dashboard',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                    SizedBox(width: 10),
                    Icon(Icons.arrow_forward, size: 17),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            Container(
              padding: const EdgeInsets.all(13),
              decoration: BoxDecoration(
                color: background,
                borderRadius: BorderRadius.circular(9),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.shield_outlined,
                    color: Color(0xFF16B8A6),
                    size: 18,
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'This portal is restricted to authorized personnel. '
                      'Access is monitored and protected by role-based access control.',
                      style: TextStyle(color: muted, fontSize: 10, height: 1.6),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Center(
              child: TextButton(
                onPressed: () => Navigator.of(context).maybePop(),
                child: const Text(
                  'Patient Login',
                  style: TextStyle(color: Color(0xFF16B8A6), fontSize: 12),
                ),
              ),
            ),

            const Center(
              child: Text(
                'Need assistance? Contact IT Support',
                style: TextStyle(color: muted, fontSize: 10),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Role Button
  Widget _roleButton({
    required String title,
    required IconData icon,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(9),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 13),
        decoration: BoxDecoration(
          color: selected ? teal.withValues(alpha: 0.15) : background,
          borderRadius: BorderRadius.circular(9),
          border: Border.all(color: selected ? teal : const Color(0xFF334155)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: selected ? const Color(0xFF16B8A6) : muted,
              size: 17,
            ),
            const SizedBox(width: 7),
            Flexible(
              child: Text(
                title,
                style: TextStyle(
                  color: selected ? Colors.white : muted,
                  fontSize: 11,
                  fontWeight: selected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Text Field
  Widget _field({
    required String label,
    required String hint,
    required IconData icon,
    required TextEditingController controller,
    required String? Function(String?) validator,
    bool obscureText = false,
    Widget? suffixIcon,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFFE2E8F0),
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 9),

        TextFormField(
          controller: controller,
          obscureText: obscureText,
          validator: validator,
          style: const TextStyle(color: Colors.white, fontSize: 13),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Color(0xFF64748B), fontSize: 11),
            prefixIcon: Icon(icon, color: const Color(0xFF16B8A6), size: 19),
            suffixIcon: suffixIcon,
            filled: true,
            fillColor: background,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 16,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(9),
              borderSide: const BorderSide(color: Color(0xFF334155)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(9),
              borderSide: const BorderSide(color: Color(0xFF16B8A6)),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(9),
              borderSide: const BorderSide(color: Colors.redAccent),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(9),
              borderSide: const BorderSide(color: Colors.redAccent),
            ),
          ),
        ),
      ],
    );
  }
}
