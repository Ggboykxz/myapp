
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:ui';

import 'onboarding_payments_screen.dart';
import 'onboarding_trust_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        children: [
          _buildWelcomePage(),
          OnboardingPaymentsScreen(controller: _pageController),
          const OnboardingTrustScreen(),
        ],
      ),
    );
  }

  Widget _buildWelcomePage() {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDarkMode ? const Color(0xFF102216) : const Color(0xFFF6F8F6),
      body: Stack(
        children: [
          // Top gradient
          Positioned(
            top: -100,
            left: -100,
            right: -100,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.6,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    theme.primaryColor.withOpacity(0.1),
                    theme.primaryColor.withOpacity(0),
                  ],
                ),
              ),
            ),
          ),
          // Skip Button
          Positioned(
            top: 60,
            right: 20,
            child: TextButton(
              onPressed: () {},
              child: Text(
                'Passer',
                style: TextStyle(color: isDarkMode ? Colors.grey[400] : Colors.grey[600]),
              ),
            ),
          ),

          // Image Collage
          Positioned.fill(
            child: Center(
              child: SizedBox(
                height: 600,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Transform.rotate(
                      angle: 0.1, // Approx 6 degrees
                      child: Container(
                        width: MediaQuery.of(context).size.width * 0.75,
                        height: 450,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(40),
                          border: Border.all(color: isDarkMode ? const Color(0xFF1A3324) : Colors.white, width: 4),
                          boxShadow: const [
                            BoxShadow(color: Colors.black26, blurRadius: 50, offset: Offset(0, 20))
                          ],
                          image: const DecorationImage(
                            image: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuDBqrQFwbh6-g83A1n8fO-j2uo2VWHLomoQDVlRgmVnJbfwRhpOt87O98XpBWvjQfa78CH8paRPlwA9_oQCZENGv-TjM7qKXyPkEBzmezYytYqNW73yZe4cGnZ1liO4r4zAza545_xiZ2SCr4mdarZ_ArmZY4EjuVpr_NoyrPsHbW2zWaUNsw-IVweLiMpyOcXtZqMvLMDr1fVfnFVZ6P7Swgv7IMqvEQWftPNgcmC6Fu2rdy9XpRqXLn5faHiEJtnqjpepv9TTz_ib'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    Transform.rotate(
                      angle: -0.15, // Approx -9 degrees
                      child: Container(
                        width: MediaQuery.of(context).size.width * 0.75,
                        height: 400,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(40),
                          border: Border.all(color: isDarkMode ? const Color(0xFF1A3324) : Colors.white, width: 4),
                          boxShadow: const [
                            BoxShadow(color: Colors.black26, blurRadius: 50, offset: Offset(0, 20))
                          ],
                           image: const DecorationImage(
                            image: NetworkImage('https://lh3.googleusercontent.com/aida-public/AB6AXuCcH0vmbEyF6Y9ElRJfW6zMY9nRgCPFEN27vyJjF6l-bn_oncWFPrSTGwt--1voM1TgmQwbX9YHyb8ZYK9ulPVPiEoigFQrPx7YP4NpfvoXRnoAGVUfRWxzxZT-lAa73X01fr5nzauLCZ3ZbTffB59IE1QDRWo3D1F0fSezxSt1aydlTbinAMXd338EhgAogU86ATBGOgSD7bSe_sQU-2Tw2G2BxydkHgwzotx7ltFeqy9Stp1orm5IUc1ByoQ_9P4NC6JtHYSh3HAS'),
                            fit: BoxFit.cover,
                          ),
                        ),
                         child: Align(
                          alignment: Alignment.bottomRight,
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: BackdropFilter(
                                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: isDarkMode ? Colors.black.withOpacity(0.6) : Colors.white.withOpacity(0.8),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(Icons.directions_car, color: Color(0xFF13EC5B), size: 16),
                                      SizedBox(width: 8),
                                      Text('Véhicules', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Bottom Sheet
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
              decoration: BoxDecoration(
                color: isDarkMode ? const Color(0xFF1A3324) : Colors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(40),
                  topRight: Radius.circular(40),
                ),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 30, offset: const Offset(0, -10))],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 48, height: 6,
                    decoration: BoxDecoration(
                      color: isDarkMode ? Colors.grey[800] : Colors.grey[200],
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Louez tout,\npartout au Gabon',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.workSans(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: isDarkMode ? Colors.white : Colors.black,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'De l\'immobilier aux véhicules, trouvez ce dont vous avez besoin en quelques clics.',
                    textAlign: TextAlign.center,
                     style: TextStyle(color: Colors.grey, fontSize: 16, height: 1.5),
                  ),
                  const SizedBox(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(width: 32, height: 8, decoration: BoxDecoration(color: isDarkMode ? theme.primaryColor : Colors.black, borderRadius: BorderRadius.circular(4))),
                      const SizedBox(width: 8),
                      Container(width: 8, height: 8, decoration: BoxDecoration(color: Colors.grey[300], shape: BoxShape.circle)),
                      const SizedBox(width: 8),
                      Container(width: 8, height: 8, decoration: BoxDecoration(color: Colors.grey[300], shape: BoxShape.circle)),
                    ],
                  ),
                  const SizedBox(height: 32),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 56),
                      backgroundColor: isDarkMode ? Colors.white : Colors.black,
                      foregroundColor: isDarkMode ? Colors.black : Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                    onPressed: () {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 500),
                        curve: Curves.easeInOut,
                      );
                    },
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Suivant', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        SizedBox(width: 8),
                        Icon(Icons.arrow_forward),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
