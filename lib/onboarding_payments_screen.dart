
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OnboardingPaymentsScreen extends StatelessWidget {
  final PageController controller;

  const OnboardingPaymentsScreen({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDarkMode ? const Color(0xFF102216) : const Color(0xFFF6F8F6),
      body: SafeArea(
        child: Column(
          children: [
            AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              actions: [
                TextButton(
                  onPressed: () {},
                  child: Text(
                    'Passer',
                    style: TextStyle(color: isDarkMode ? Colors.grey[400] : Colors.grey[600]),
                  ),
                ),
              ],
            ),
            Expanded(
              child: Center(
                child: Stack(
                  alignment: Alignment.center,
                  clipBehavior: Clip.none,
                  children: [
                    // Blurred background
                    Container(
                      width: 320,
                      height: 320,
                      decoration: BoxDecoration(
                        color: theme.primaryColor.withOpacity(isDarkMode ? 0.1 : 0.2),
                        shape: BoxShape.circle,
                      ),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 80, sigmaY: 80),
                        child: Container(),
                      ),
                    ),

                    // Phone mockup
                    Transform.rotate(
                      angle: -0.05, // -3 degrees
                      child: Container(
                        width: 176,
                        height: 320,
                        decoration: BoxDecoration(
                          color: isDarkMode ? const Color(0xFF1A3324) : Colors.white,
                          borderRadius: BorderRadius.circular(40),
                          border: Border.all(color: isDarkMode ? const Color(0xFF4A5568) : Colors.black, width: 6),
                          boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 30, offset: Offset(0, 15))],
                        ),
                        child: Column(
                          children: [
                            Container(
                              height: 20,
                              width: 80,
                              decoration: BoxDecoration(
                                color: isDarkMode ? const Color(0xFF4A5568) : Colors.black,
                                borderRadius: const BorderRadius.vertical(bottom: Radius.circular(12)),
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.stretch,
                                  children: [
                                    // User profile + name
                                    Row(
                                      children: [
                                        Container(width: 24, height: 24, decoration: BoxDecoration(shape: BoxShape.circle, color: isDarkMode ? Colors.grey[700] : Colors.grey[200])),
                                        const SizedBox(width: 8),
                                        Container(width: 64, height: 8, decoration: BoxDecoration(borderRadius: BorderRadius.circular(4), color: isDarkMode ? Colors.grey[700] : Colors.grey[200])),
                                      ],
                                    ),
                                    const SizedBox(height: 12),
                                    // Total amount
                                    Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: isDarkMode ? const Color(0xFF2D3748) : const Color(0xFFF7FAFC),
                                        borderRadius: BorderRadius.circular(16),
                                        border: Border.all(color: isDarkMode ? Colors.grey[700]! : Colors.grey[200]!)
                                      ),
                                      child: Column(
                                        children: [
                                          Text('TOTAL', style: TextStyle(fontSize: 10, color: Colors.grey[500])),
                                          const Text('15 000 F', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                    // Payment options
                                    _buildPaymentOption(brandColor: const Color(0xFFE40000), letter: 'A', isSelected: true, isDarkMode: isDarkMode),
                                    const SizedBox(height: 8),
                                    _buildPaymentOption(brandColor: const Color(0xFF0067A5), letter: 'M', isSelected: false, isDarkMode: isDarkMode),
                                    const SizedBox(height: 8),
                                    _buildPaymentOption(brandColor: isDarkMode ? Colors.white : Colors.black, icon: Icons.credit_card, isSelected: false, isDarkMode: isDarkMode),
                                    const Spacer(),
                                    // Confirm button
                                    Container(
                                      height: 32,
                                      decoration: BoxDecoration(
                                        color: theme.primaryColor,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: const Center(child: Text('Confirmer', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 12))),
                                    ),
                                    const SizedBox(height: 8),
                                  ],
                                ),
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
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
              child: Column(
                children: [
                  Text(
                    'Paiements simplifiés',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.workSans(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: isDarkMode ? Colors.white : Colors.black,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Réglez vos réservations en toute sécurité avec Airtel Money, Moov Money ou par carte bancaire.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: isDarkMode ? Colors.grey[400] : Colors.grey[600], fontSize: 16, height: 1.5),
                  ),
                  const SizedBox(height: 32),
                   Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(width: 8, height: 8, decoration: BoxDecoration(color: Colors.grey[300], shape: BoxShape.circle)),
                      const SizedBox(width: 8),
                      Container(width: 32, height: 8, decoration: BoxDecoration(color: isDarkMode ? theme.primaryColor : Colors.black, borderRadius: BorderRadius.circular(4))),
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
                      controller.nextPage(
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
            )
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentOption({required Color brandColor, String? letter, IconData? icon, required bool isSelected, required bool isDarkMode}) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: brandColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: brandColor.withOpacity(0.2))
      ),
      child: Row(
        children: [
          Container(
            width: 24, height: 24,
            decoration: BoxDecoration(color: brandColor, shape: BoxShape.circle),
            child: Center(
              child: letter != null
                ? Text(letter, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 10))
                : Icon(icon, color: isDarkMode ? Colors.black : Colors.white, size: 14),
            ),
          ),
          const SizedBox(width: 8),
          Container(width: 48, height: 6, decoration: BoxDecoration(borderRadius: BorderRadius.circular(3), color: isDarkMode ? Colors.grey[600] : Colors.grey[300])),
          const Spacer(),
          Container(
            width: 12, height: 12,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: isSelected ? brandColor : (isDarkMode ? Colors.grey[600]! : Colors.grey[400]!), width: 2),
            ),
          ),
        ],
      ),
    );
  }
}
