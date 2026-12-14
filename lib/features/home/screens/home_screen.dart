import 'package:flutter/material.dart';

import '../../../shared/widgets/app_navigation_bar.dart';

// Home widgets
import '../widgets/hero_section.dart';
import '../widgets/trust_strip.dart';
import '../widgets/medical_departments_section.dart';
import '../widgets/how_it_works_section.dart';
import '../widgets/featured_doctors_section.dart';
import '../widgets/testimonials_section.dart';
import '../widgets/faq_section.dart';
import '../widgets/footer_section.dart';

// Other screens
import '../../departments/screens/departments_screen.dart';
import '../../doctors/screens/doctors_screen.dart';
import '../../about/screens/about_screen.dart';
import '../../auth/screens/auth_screen.dart';
import '../../urgent_care/screens/urgent_care_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentPage = 0;

  late final List<Widget> pages = [
    const _HomeContent(),
    const DepartmentsScreen(),
    const DoctorsScreen(),
    const AboutScreen(),

    AuthScreen(
      onBackToHome: () {
        navigateTo(0);
      },
    ),

    const UrgentCareScreen(),
  ];

  // Navigate Between Pages
  void navigateTo(int index) {
    setState(() {
      currentPage = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Hide navigation bar on Patient Login
          if (currentPage != 4)
            AppNavigationBar(
              selectedIndex: currentPage <= 3 ? currentPage : -1,
              onItemSelected: navigateTo,
              onLoginPressed: () {
                navigateTo(4);
              },
              onUrgentCarePressed: () {
                navigateTo(5);
              },
            ),

          // Display Selected Screen
          Expanded(
            child: IndexedStack(index: currentPage, children: pages),
          ),
        ],
      ),
    );
  }
}

class _HomeContent extends StatelessWidget {
  const _HomeContent();

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      child: Column(
        children: [
          HeroSection(),
          TrustStrip(),
          MedicalDepartmentsSection(),
          HowItWorksSection(),
          FeaturedDoctorsSection(),
          TestimonialsSection(),
          FaqSection(),
          FooterSection(),
        ],
      ),
    );
  }
}
