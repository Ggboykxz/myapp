
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:myapp/login_screen.dart';
import 'package:myapp/signup_loading_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  bool _isPasswordVisible = false;
  bool _termsAccepted = false;

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDarkMode ? const Color(0xFF102216) : const Color(0xFFF6F8F6),
      body: Stack(
        children: [
          // Background decorations
          Positioned(
            top: -MediaQuery.of(context).size.height * 0.1,
            right: -MediaQuery.of(context).size.width * 0.1,
            child: Container(
              width: MediaQuery.of(context).size.width * 0.6,
              height: MediaQuery.of(context).size.height * 0.6,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF13EC5B).withOpacity(0.1),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF13EC5B).withOpacity(0.1),
                    blurRadius: 100,
                  )
                ],
              ),
            ),
          ),
          Positioned(
            top: MediaQuery.of(context).size.height * 0.4,
            left: -MediaQuery.of(context).size.width * 0.2,
            child: Container(
              width: MediaQuery.of(context).size.width * 0.5,
              height: MediaQuery.of(context).size.height * 0.5,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.blue.withOpacity(0.05),
                boxShadow: [
                  BoxShadow(
                    color: Colors.blue.withOpacity(0.05),
                    blurRadius: 120,
                  )
                ],
              ),
            ),
          ),
          // Main Content
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 400),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Logo
                      Container(
                        width: 64,
                        height: 64,
                        margin: const EdgeInsets.only(bottom: 16),
                        decoration: BoxDecoration(
                          color: isDarkMode ? Colors.white : Colors.grey.shade900,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 20,
                              offset: const Offset(0, 5),
                            )
                          ],
                        ),
                        child: const Icon(
                          Icons.location_on,
                          color: Color(0xFF13EC5B),
                          size: 40,
                        ),
                      ),
                      
                      // Title
                      Text(
                        'Inscription',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.workSans(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: isDarkMode ? Colors.white : Colors.black,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Créez votre compte pour commencer à louer',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.workSans(
                          fontSize: 14,
                          color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 32),

                      // Form
                      _buildTextField(
                        isDarkMode: isDarkMode,
                        label: 'Nom complet',
                        icon: Icons.badge_outlined,
                        placeholder: 'Ex: Jean Dupont',
                      ),
                      const SizedBox(height: 20),
                      _buildTextField(
                        isDarkMode: isDarkMode,
                        label: 'Email',
                        icon: Icons.mail_outline,
                        placeholder: 'Ex: jean.dupont@email.com',
                        keyboardType: TextInputType.emailAddress,
                      ),
                      const SizedBox(height: 20),
                      _buildTextField(
                        isDarkMode: isDarkMode,
                        label: 'Numéro de téléphone',
                        icon: Icons.call_outlined,
                        placeholder: 'Ex: +241 07 00 00 00',
                        keyboardType: TextInputType.phone,
                      ),
                      const SizedBox(height: 20),
                      _buildTextField(
                        isDarkMode: isDarkMode,
                        label: 'Mot de passe',
                        icon: Icons.lock_outline,
                        placeholder: '••••••••',
                        isPassword: true,
                        isPasswordVisible: _isPasswordVisible,
                        onToggleVisibility: () {
                          setState(() {
                            _isPasswordVisible = !_isPasswordVisible;
                          });
                        },
                      ),
                      const SizedBox(height: 24),
                      
                      // Terms and Conditions
                      Row(
                        children: [
                          Checkbox(
                            value: _termsAccepted,
                            onChanged: (value) {
                              setState(() {
                                _termsAccepted = value!;
                              });
                            },
                            activeColor: isDarkMode ? const Color(0xFF13EC5B) : Colors.black,
                          ),
                          Expanded(
                            child: Text.rich(
                              TextSpan(
                                text: 'J\'accepte les ',
                                style: GoogleFonts.workSans(
                                  color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade600,
                                ),
                                children: [
                                  TextSpan(
                                    text: 'conditions générales',
                                    style: GoogleFonts.workSans(
                                      color: isDarkMode ? const Color(0xFF13EC5B) : Colors.black,
                                      fontWeight: FontWeight.bold,
                                      decoration: TextDecoration.underline,
                                    ),
                                    // Add recognizer for navigation
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),

                      // Sign up Button
                      ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(builder: (context) => const SignupLoadingScreen()),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isDarkMode ? const Color(0xFF13EC5B) : Colors.grey.shade900,
                          foregroundColor: isDarkMode ? Colors.black : Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          elevation: 5,
                          shadowColor: isDarkMode ? const Color(0xFF13EC5B).withOpacity(0.4) : Colors.black.withOpacity(0.4),
                        ),
                        child: Text(
                          'S\'inscrire',
                          style: GoogleFonts.workSans(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                      ),
                      
                      // Divider
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 24.0),
                        child: Row(
                          children: [
                             Expanded(child: Divider(thickness: 0.5)),
                             Padding(
                              padding: EdgeInsets.symmetric(horizontal: 8.0),
                              child: Text('OU', style: TextStyle(color: Colors.grey)),
                            ),
                             Expanded(child: Divider(thickness: 0.5)),
                          ],
                        ),
                      ),
                      
                      // Social Logins
                      Row(
                        children: [
                          Expanded(child: _buildSocialButton(isDarkMode: isDarkMode, label: 'Google', isGoogle: true)),
                          const SizedBox(width: 16),
                          Expanded(child: _buildSocialButton(isDarkMode: isDarkMode, label: 'Facebook', isGoogle: false)),
                        ],
                      ),
                      
                      // Sign in link
                      Padding(
                        padding: const EdgeInsets.only(top: 24.0),
                        child: Text.rich(
                          TextSpan(
                            text: 'Déjà un compte ? ',
                            style: GoogleFonts.workSans(
                              color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade600,
                              fontSize: 14,
                            ),
                            children: [
                              TextSpan(
                                text: 'Se connecter',
                                style: GoogleFonts.workSans(
                                  color: isDarkMode ? const Color(0xFF13EC5B) : Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(builder: (context) => const LoginScreen()),
                                    );
                                  },
                              ),
                            ],
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required bool isDarkMode,
    required String label,
    required IconData icon,
    required String placeholder,
    bool isPassword = false,
    bool isPasswordVisible = false,
    VoidCallback? onToggleVisibility,
    TextInputType? keyboardType,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4.0, bottom: 8.0),
          child: Text(
            label,
            style: GoogleFonts.workSans(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade500,
              letterSpacing: 0.8,
            ),
          ),
        ),
        TextField(
          obscureText: isPassword && !isPasswordVisible,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: placeholder,
            hintStyle: TextStyle(color: isDarkMode ? Colors.grey.shade600 : Colors.grey.shade400),
            prefixIcon: Icon(icon, color: isDarkMode ? Colors.grey.shade400 : Colors.grey.shade500),
            suffixIcon: isPassword
                ? IconButton(
                    icon: Icon(
                      isPasswordVisible ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                      color: Colors.grey.shade500,
                    ),
                    onPressed: onToggleVisibility,
                  )
                : null,
            filled: true,
            fillColor: isDarkMode ? const Color(0xFF1A3324) : Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: isDarkMode ? Colors.grey.shade800 : Colors.grey.shade200, width: 1),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: isDarkMode ? const Color(0xFF13EC5B) : Colors.black, width: 2),
            ),
          ),
          style: TextStyle(color: isDarkMode ? Colors.white : Colors.black),
        ),
      ],
    );
  }

  Widget _buildSocialButton({required bool isDarkMode, required String label, required bool isGoogle}) {
    // In a real app, you would use a package like flutter_svg to render SVG icons.
    // For this example, we'll just use a placeholder.
    return OutlinedButton(
      onPressed: () {},
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 12),
        backgroundColor: isDarkMode ? const Color(0xFF1A3324) : Colors.white,
        side: BorderSide(color: isDarkMode ? Colors.grey.shade700 : Colors.grey.shade300, width: 1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Using a placeholder icon as we can't render SVG easily without a package
          Icon(isGoogle ? Icons.android : Icons.facebook, color: isGoogle ? Colors.red : Colors.blue, size: 20,),
          const SizedBox(width: 12),
          Text(
            label,
            style: GoogleFonts.workSans(
              fontWeight: FontWeight.w600,
              color: isDarkMode ? Colors.white : Colors.grey.shade700,
            ),
          ),
        ],
      ),
    );
  }
}
