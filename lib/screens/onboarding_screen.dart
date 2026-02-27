import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:ui';
import 'login_screen.dart';
import '../utils/theme.dart';

/// Model for Onboarding Pages
class OnboardingModel {
  final String title;
  final String description;
  final IconData icon;
  final Color color;

  const OnboardingModel({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  // Use a static list to avoid initialization issues during rebuilds
  static const List<OnboardingModel> _onboardingPages = [
    OnboardingModel(
      title: 'Precision Currency\nConversion',
      description:
          'Get the most accurate exchange rates from around the globe in real-time.',
      icon: Icons.currency_exchange_rounded,
      color: Color(0xFF6366F1), // Indigo
    ),
    OnboardingModel(
      title: 'Global Market\nInsights',
      description:
          'Stay ahead with live updates and comprehensive market trends.',
      icon: Icons.analytics_rounded,
      color: Color(0xFFF59E0B), // Amber
    ),
    OnboardingModel(
      title: 'Secure & Seamless\nExperience',
      description:
          'Fast, reliable, and designed for the modern financial world.',
      icon: Icons.security_rounded,
      color: Color(0xFF10B981), // Emerald
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Safety check for index
    final currentPageData =
        _onboardingPages[_currentPage % _onboardingPages.length];

    return Scaffold(
      backgroundColor: AppTheme.primaryBlue,
      body: Stack(
        children: [
          // Background Glow 1 - Top Left
          AnimatedPositioned(
            duration: const Duration(milliseconds: 600),
            top: -100,
            left: _currentPage == 0 ? -50 : -150,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: currentPageData.color.withOpacity(0.12),
                    blurRadius: 100,
                    spreadRadius: 50,
                  ),
                ],
              ),
            ),
          ),

          // Background Glow 2 - Bottom Right
          Positioned(
            bottom: -50,
            right: -50,
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.accentGold.withOpacity(0.08),
                    blurRadius: 80,
                    spreadRadius: 40,
                  ),
                ],
              ),
            ),
          ),

          // Main Content
          PageView.builder(
            controller: _pageController,
            onPageChanged: (int page) {
              setState(() {
                _currentPage = page;
              });
            },
            itemCount: _onboardingPages.length,
            itemBuilder: (context, index) {
              return OnboardingPageWidget(model: _onboardingPages[index]);
            },
          ),

          // Glassy Skip Button
          Positioned(
            top: MediaQuery.of(context).padding.top + 10,
            right: 20,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 300),
              opacity: _currentPage == _onboardingPages.length - 1 ? 0.0 : 1.0,
              child: IgnorePointer(
                ignoring: _currentPage == _onboardingPages.length - 1,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.05),
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.1),
                        ),
                      ),
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const LoginScreen(),
                            ),
                          );
                        },
                        child: Text(
                          'SKIP',
                          style: GoogleFonts.outfit(
                            color: AppTheme.textWhite.withOpacity(0.7),
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                            letterSpacing: 1.5,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Bottom Navigation Area
          Positioned(
            bottom: 50,
            left: 30,
            right: 30,
            child: Row(
              children: [
                // Indicators
                Row(
                  children: List.generate(
                    _onboardingPages.length,
                    (index) => AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.only(right: 8),
                      height: 6,
                      width: _currentPage == index ? 24 : 6,
                      decoration: BoxDecoration(
                        color:
                            _currentPage == index
                                ? AppTheme.accentGold
                                : AppTheme.textGrey.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
                ),
                const Spacer(),

                // Next/Get Started Button
                GestureDetector(
                  onTap: () {
                    if (_currentPage == _onboardingPages.length - 1) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginScreen(),
                        ),
                      );
                    } else {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 500),
                        curve: Curves.fastOutSlowIn,
                      );
                    }
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 16,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.accentGold,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.accentGold.withOpacity(0.3),
                          blurRadius: 15,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          _currentPage == _onboardingPages.length - 1
                              ? 'GET STARTED'
                              : 'CONTINUE',
                          style: GoogleFonts.outfit(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: AppTheme.primaryBlue,
                            letterSpacing: 1,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Icon(
                          _currentPage == _onboardingPages.length - 1
                              ? Icons.check_circle_outline
                              : Icons.arrow_forward_rounded,
                          size: 18,
                          color: AppTheme.primaryBlue,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class OnboardingPageWidget extends StatelessWidget {
  final OnboardingModel model;

  const OnboardingPageWidget({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(40.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icon Container with Glassmorphism
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 220,
                height: 220,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: model.color.withOpacity(0.03),
                ),
              ),
              ClipRRect(
                borderRadius: BorderRadius.circular(110),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                  child: Container(
                    padding: const EdgeInsets.all(50),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withOpacity(0.05),
                      border: Border.all(
                        color: model.color.withOpacity(0.2),
                        width: 1,
                      ),
                    ),
                    child: Icon(model.icon, size: 90, color: model.color),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 60),
          Text(
            model.title,
            textAlign: TextAlign.center,
            style: GoogleFonts.outfit(
              fontSize: 34,
              fontWeight: FontWeight.bold,
              color: AppTheme.textWhite,
              height: 1.1,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            model.description,
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 16,
              color: AppTheme.textGrey,
              height: 1.6,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
