import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _netIdController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _showPasswordError = false;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _netIdController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() {
    setState(() {
      _showPasswordError = _passwordController.text.isEmpty;
    });
    if (!_showPasswordError && _netIdController.text.isNotEmpty) {
      Navigator.pushReplacementNamed(context, '/dashboard');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.canvasCream,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 56),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                    border: Border.all(
                      color: AppColors.outlineVariant.withOpacity(0.3),
                    ),
                  ),
                  child: const Icon(
                    Icons.eco,
                    color: AppColors.greenAccent,
                    size: 30,
                  ),
                ),
                const SizedBox(height: 24),

                // Title
                Text(
                  'TurfMaster',
                  style: AppTextStyles.h1Heading
                      .copyWith(color: AppColors.houseGreen),
                ),
                const SizedBox(height: 4),
                Text(
                  'Sign in to manage operations',
                  style: AppTextStyles.bodyBase.copyWith(color: AppColors.outline),
                ),
                const SizedBox(height: 56),

                // Net ID Field
                _buildTextField(
                  controller: _netIdController,
                  label: 'Net ID',
                  hasError: false,
                ),
                const SizedBox(height: 24),

                // Password Field with Error
                _buildTextField(
                  controller: _passwordController,
                  label: 'Password',
                  hasError: _showPasswordError,
                  errorText: 'Password is required.',
                  isPassword: true,
                ),
                const SizedBox(height: 32),

                // Login Button
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    onPressed: _handleLogin,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.greenAccent,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(50),
                      ),
                      elevation: 0,
                      shadowColor: const Color(0x2600754A),
                    ),
                    child: Text(
                      'Login',
                      style: AppTextStyles.labelSmall
                          .copyWith(color: Colors.white),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Forgot Password
                GestureDetector(
                  onTap: () {},
                  child: Text(
                    'Forgot Password?',
                    style: AppTextStyles.labelSmall.copyWith(
                      color: AppColors.houseGreen,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required bool hasError,
    String? errorText,
    bool isPassword = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 64,
          decoration: BoxDecoration(
            color: hasError
                ? AppColors.errorContainer.withOpacity(0.3)
                : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: hasError
                  ? AppColors.semanticRed
                  : AppColors.outlineVariant,
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 2,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: TextField(
            controller: controller,
            obscureText: isPassword && _obscurePassword,
            style: AppTextStyles.bodyBase.copyWith(color: AppColors.onSurface),
            decoration: InputDecoration(
              labelText: label,
              labelStyle: GoogleFonts.manrope(
                color: hasError ? AppColors.semanticRed : AppColors.outline,
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
              floatingLabelStyle: GoogleFonts.manrope(
                color: hasError
                    ? AppColors.semanticRed
                    : AppColors.greenAccent,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
              suffixIcon: hasError
                  ? const Icon(Icons.error, color: AppColors.semanticRed)
                  : isPassword
                      ? GestureDetector(
                          onTap: () {
                            setState(() => _obscurePassword = !_obscurePassword);
                          },
                          child: Icon(
                            _obscurePassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: AppColors.outline,
                          ),
                        )
                      : null,
            ),
          ),
        ),
        if (hasError && errorText != null) ...[
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.only(left: 4),
            child: Text(
              errorText,
              style: AppTextStyles.labelSmall.copyWith(
                color: AppColors.semanticRed,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
