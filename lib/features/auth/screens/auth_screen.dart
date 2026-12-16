import 'package:flutter/material.dart';

import 'staff_login_screen.dart';
import '../../patient_dashboard/screens/patient_dashboard_screen.dart';

class AuthScreen extends StatefulWidget {
  final VoidCallback? onBackToHome;

  const AuthScreen({super.key, this.onBackToHome});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  static const Color background = Color(0xFF0B1424);
  static const Color surface = Color(0xFF121D2F);
  static const Color teal = Color(0xFF0E8B7B);
  static const Color muted = Color(0xFF94A3B8);

  bool isLogin = true;
  bool obscurePassword = true;
  bool rememberMe = false;

  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  // Back to Home
  void backToHome() {
    if (widget.onBackToHome != null) {
      widget.onBackToHome!();
    } else {
      Navigator.of(context).maybePop();
    }
  }

  // Open Staff Portal
  void openStaffPortal() {
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => const StaffLoginScreen()));
  }

  // Open Patient Dashboard
  void openPatientDashboard() {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const PatientDashboardScreen()));
  }

  // Handle Authentication
  void handleAuthentication() {
    if (!formKey.currentState!.validate()) return;

    if (isLogin) {
      openPatientDashboard();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Registration functionality will be connected later.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isDesktop = constraints.maxWidth >= 850;

            if (isDesktop) {
              return Row(
                children: [
                  Expanded(flex: 45, child: _buildWelcomePanel()),
                  Expanded(
                    flex: 55,
                    child: SingleChildScrollView(child: _buildFormPanel()),
                  ),
                ],
              );
            }

            return SingleChildScrollView(
              child: Column(
                children: [_buildMobileHeader(), _buildFormPanel()],
              ),
            );
          },
        ),
      ),
    );
  }

  // Welcome Panel
  Widget _buildWelcomePanel() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      padding: const EdgeInsets.all(48),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0E8B7B), Color(0xFF07594F)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildLogo(dark: true),

          const Spacer(),

          const Text(
            'Welcome Back\nto VitaHealth',
            style: TextStyle(
              color: Colors.white,
              fontSize: 42,
              fontWeight: FontWeight.bold,
              height: 1.2,
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            'Your health journey starts here. '
            'Access your medical services securely and easily.',
            style: TextStyle(color: Colors.white70, fontSize: 16, height: 1.7),
          ),

          const SizedBox(height: 45),

          _featureItem(
            Icons.calendar_month_outlined,
            'Upcoming Appointments',
            'Manage and track your appointments.',
          ),

          _featureItem(
            Icons.health_and_safety_outlined,
            'Encrypted Health Records',
            'Your medical records are protected.',
          ),

          _featureItem(
            Icons.support_agent_outlined,
            '24/7 Urgent Care Support',
            'Medical assistance whenever you need it.',
          ),

          const Spacer(),

          const Row(
            children: [
              Icon(Icons.favorite, color: Colors.white, size: 25),
              SizedBox(width: 10),
              Text(
                '12,000+ patients trust VitaHealth',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),

          const SizedBox(height: 30),

          TextButton.icon(
            onPressed: backToHome,
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            label: const Text(
              'Back to Home',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  // Mobile Header
  Widget _buildMobileHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0E8B7B), Color(0xFF07594F)],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildLogo(dark: true),

          const SizedBox(height: 25),

          const Text(
            'Welcome Back to VitaHealth',
            style: TextStyle(
              color: Colors.white,
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Your health journey starts here.',
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }

  // Form Panel
  Widget _buildFormPanel() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 35),
      color: background,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Patient Portal',
                  style: TextStyle(
                    color: teal,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  isLogin ? 'Patient Sign In' : 'Create Account',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  'Access your personal healthcare dashboard.',
                  style: TextStyle(color: muted, fontSize: 14),
                ),

                const SizedBox(height: 30),

                if (isLogin) _buildBookingBanner(),

                if (!isLogin) ...[
                  _buildLabel('Full Name'),

                  _buildTextField(
                    controller: nameController,
                    hint: 'Enter your full name',
                    icon: Icons.person_outline,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter your name';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 20),
                ],

                _buildLabel('Email Address'),

                _buildTextField(
                  controller: emailController,
                  hint: 'Enter your email address',
                  icon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null ||
                        !RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                      return 'Enter a valid email address';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 20),

                _buildLabel('Password'),

                _buildTextField(
                  controller: passwordController,
                  hint: 'Enter your password',
                  icon: Icons.lock_outline,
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
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.length < 6) {
                      return 'Password must be at least 6 characters';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 15),

                if (isLogin)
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

                      const Text('Remember me', style: TextStyle(color: muted)),

                      const Spacer(),

                      TextButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Password recovery will be available soon.',
                              ),
                            ),
                          );
                        },
                        child: const Text(
                          'Forgot Password?',
                          style: TextStyle(color: teal),
                        ),
                      ),
                    ],
                  ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: ElevatedButton(
                    onPressed: handleAuthentication,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: teal,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      isLogin ? 'Sign In & Continue' : 'Create Account',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: OutlinedButton.icon(
                    onPressed: openStaffPortal,
                    icon: const Icon(Icons.admin_panel_settings_outlined),
                    label: const Text('Staff Portal Login'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: teal),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                Center(
                  child: Wrap(
                    alignment: WrapAlignment.center,
                    children: [
                      Text(
                        isLogin
                            ? "Don't have an account? "
                            : 'Already have an account? ',
                        style: const TextStyle(color: muted),
                      ),

                      GestureDetector(
                        onTap: () {
                          setState(() {
                            isLogin = !isLogin;
                          });
                        },
                        child: Text(
                          isLogin ? 'Create Account' : 'Sign In',
                          style: const TextStyle(
                            color: teal,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                const Divider(color: Color(0xFF263449)),

                const SizedBox(height: 15),

                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.shield_outlined, color: teal, size: 18),
                    SizedBox(width: 8),
                    Flexible(
                      child: Text(
                        'Your information is protected with secure encryption.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: muted, fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Booking Banner
  Widget _buildBookingBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      margin: const EdgeInsets.only(bottom: 25),
      decoration: BoxDecoration(
        color: const Color(0xFF142B38),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: teal.withValues(alpha: 0.4)),
      ),
      child: const Row(
        children: [
          Icon(Icons.calendar_today_outlined, color: teal),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              'Sign in to continue accessing your healthcare services.',
              style: TextStyle(color: Colors.white70, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }

  // Logo
  Widget _buildLogo({required bool dark}) {
    return Row(
      children: [
        const Icon(Icons.favorite, color: Colors.white, size: 30),

        const SizedBox(width: 10),

        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'VitaHealth',
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            Text(
              'VIRTUAL HOSPITAL',
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.75),
                fontSize: 9,
                letterSpacing: 2,
              ),
            ),
          ],
        ),
      ],
    );
  }

  // Feature Item
  Widget _featureItem(IconData icon, String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 25),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.white, size: 24),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Field Label
  Widget _buildLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // Text Field
  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool obscureText = false,
    Widget? suffixIcon,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      keyboardType: keyboardType,
      validator: validator,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: muted),
        prefixIcon: Icon(icon, color: muted),
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 17,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF263449)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: teal, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.redAccent),
        ),
      ),
    );
  }
}
