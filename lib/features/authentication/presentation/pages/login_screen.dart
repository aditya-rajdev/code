import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_dimensions.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/widgets/neo_button.dart';
import '../../../../core/widgets/neo_card.dart';
import '../../../../core/widgets/neo_text_field.dart';
import '../../../../shared/providers/auth_provider.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  int _selectedTab = 0; // 0: Login, 1: Sign Up
  final _usernameController = TextEditingController(text: 'AdityaRaj');
  final _passwordController = TextEditingController(text: 'password123');
  bool _obscurePassword = true;
  bool _rememberMe = true;

  // Sign up fields
  final _fullNameController = TextEditingController();
  final _signupUsernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _signupPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _agreeTerms = true;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    _fullNameController.dispose();
    _signupUsernameController.dispose();
    _emailController.dispose();
    _signupPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _handleLogin() async {
    final success = await ref.read(authProvider.notifier).login(
          _usernameController.text,
          _passwordController.text,
        );
    if (success && mounted) {
      context.go(RouteNames.dashboard);
    }
  }

  void _handleSignup() async {
    final success = await ref.read(authProvider.notifier).signup(
          fullName: _fullNameController.text.isNotEmpty ? _fullNameController.text : 'Aditya Raj',
          username: _signupUsernameController.text.isNotEmpty ? _signupUsernameController.text : 'AdityaRaj',
          email: _emailController.text.isNotEmpty ? _emailController.text : 'adityaraj@example.com',
          password: _signupPasswordController.text.isNotEmpty ? _signupPasswordController.text : 'password123',
        );
    if (success && mounted) {
      context.go(RouteNames.dashboard);
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isWide = constraints.maxWidth > 800;

                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Left Brand Hero (Desktop/Tablet) matching reference image
                    if (isWide) ...[
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 420),
                        child: _buildBrandHero(),
                      ),
                      const SizedBox(width: 48),
                    ],

                    // Right Auth Card matching reference image
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 440),
                      child: _buildAuthCard(auth.isLoading),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBrandHero() {
    return NeoCard(
      padding: const EdgeInsets.all(32),
      borderRadius: AppDimensions.radiusLarge,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.yellow,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: AppColors.border, width: 2),
                ),
                child: const Text(
                  '</>',
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16),
                ),
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('CodeArena', style: AppTextStyles.h2.copyWith(fontSize: 22)),
                  Text('Code. Compete. Grow.', style: AppTextStyles.bodySmall),
                ],
              ),
            ],
          ),
          const SizedBox(height: 36),
          Text(
            'Think. Code.\nWin Together.',
            style: AppTextStyles.h1.copyWith(
              fontSize: 38,
              height: 1.15,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'World-class coding contests, with friends and community. Real-time duels, college championships, and language-neutral fairness.',
            style: AppTextStyles.bodyLarge.copyWith(color: AppColors.textSecondary),
          ),
          const SizedBox(height: 32),

          // Neo-brutalist isometric blocks illustration
          Container(
            height: 150,
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFFF2F2EB),
              borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
              border: Border.all(color: AppColors.border, width: 2),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned(
                  left: 40,
                  child: _buildIsometricBox(AppColors.blue, '1v1'),
                ),
                Positioned(
                  child: _buildIsometricBox(AppColors.yellow, '</>'),
                ),
                Positioned(
                  right: 40,
                  child: _buildIsometricBox(AppColors.purple, '2v2'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIsometricBox(Color color, String label) {
    return Container(
      width: 70,
      height: 70,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border, width: 2.5),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            offset: Offset(4, 4),
            blurRadius: 0,
          ),
        ],
      ),
      child: Center(
        child: Text(
          label,
          style: AppTextStyles.button.copyWith(
            color: color == AppColors.yellow ? AppColors.textPrimary : Colors.white,
            fontSize: 16,
          ),
        ),
      ),
    );
  }

  Widget _buildAuthCard(bool isLoading) {
    return NeoCard(
      padding: const EdgeInsets.all(28),
      borderRadius: AppDimensions.radiusLarge,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Login / Sign Up Tabs
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: const Color(0xFFEFEFE8),
              borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
              border: Border.all(color: AppColors.border, width: AppDimensions.borderWidth),
            ),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedTab = 0),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: _selectedTab == 0 ? AppColors.cardLight : Colors.transparent,
                        borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
                        border: _selectedTab == 0
                            ? Border.all(color: AppColors.border, width: 1.5)
                            : null,
                      ),
                      child: Center(
                        child: Text(
                          'Login',
                          style: AppTextStyles.button.copyWith(
                            color: _selectedTab == 0 ? AppColors.textPrimary : AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedTab = 1),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: _selectedTab == 1 ? AppColors.cardLight : Colors.transparent,
                        borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
                        border: _selectedTab == 1
                            ? Border.all(color: AppColors.border, width: 1.5)
                            : null,
                      ),
                      child: Center(
                        child: Text(
                          'Sign Up',
                          style: AppTextStyles.button.copyWith(
                            color: _selectedTab == 1 ? AppColors.textPrimary : AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          if (_selectedTab == 0) ..._buildLoginForm(isLoading) else ..._buildSignupForm(isLoading),

          const SizedBox(height: 20),
          Row(
            children: [
              const Expanded(child: Divider()),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text('or continue with', style: AppTextStyles.bodySmall),
              ),
              const Expanded(child: Divider()),
            ],
          ),
          const SizedBox(height: 18),

          // Google & GitHub OAuth buttons matching reference image
          Row(
            children: [
              Expanded(
                child: NeoButton(
                  text: 'Google',
                  variant: NeoButtonVariant.light,
                  icon: const Icon(Icons.g_mobiledata_rounded, size: 24, color: AppColors.blue),
                  onPressed: () => _handleLogin(),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: NeoButton(
                  text: 'GitHub',
                  variant: NeoButtonVariant.light,
                  icon: const Icon(Icons.code_rounded, size: 20, color: AppColors.textPrimary),
                  onPressed: () => _handleLogin(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Toggle footer
          Center(
            child: TextButton(
              onPressed: () {
                setState(() => _selectedTab = _selectedTab == 0 ? 1 : 0);
              },
              child: Text(
                _selectedTab == 0
                    ? 'New here? Create an account →'
                    : 'Already have an account? Login →',
                style: AppTextStyles.button.copyWith(
                  color: AppColors.textPrimary,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildLoginForm(bool isLoading) {
    return [
      NeoTextField(
        controller: _usernameController,
        labelText: 'Username or Email',
        hintText: 'Enter your username or email',
        prefixIcon: const Icon(Icons.person_outline_rounded),
      ),
      const SizedBox(height: 16),
      NeoTextField(
        controller: _passwordController,
        labelText: 'Password',
        hintText: '••••••••',
        obscureText: _obscurePassword,
        prefixIcon: const Icon(Icons.lock_outline_rounded),
        suffixIcon: IconButton(
          icon: Icon(
            _obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined,
            color: AppColors.textSecondary,
          ),
          onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
        ),
      ),
      const SizedBox(height: 12),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Checkbox(
                value: _rememberMe,
                onChanged: (v) => setState(() => _rememberMe = v ?? true),
                activeColor: AppColors.yellow,
                checkColor: AppColors.textPrimary,
              ),
              Text('Remember Me', style: AppTextStyles.bodySmall),
            ],
          ),
          TextButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Demo: Password reset link sent to registered email!')),
              );
            },
            child: Text('Forgot Password?', style: AppTextStyles.bodySmall.copyWith(color: AppColors.purple)),
          ),
        ],
      ),
      const SizedBox(height: 16),
      NeoButton(
        text: 'Login',
        isFullWidth: true,
        height: 48,
        isLoading: isLoading,
        onPressed: _handleLogin,
      ),
    ];
  }

  List<Widget> _buildSignupForm(bool isLoading) {
    return [
      NeoTextField(
        controller: _fullNameController,
        labelText: 'Full Name',
        hintText: 'Aditya Raj',
        prefixIcon: const Icon(Icons.badge_outlined),
      ),
      const SizedBox(height: 14),
      NeoTextField(
        controller: _signupUsernameController,
        labelText: 'Unique Username',
        hintText: 'AdityaRaj',
        prefixIcon: const Icon(Icons.alternate_email_rounded),
        suffixIcon: const Padding(
          padding: EdgeInsets.all(10),
          child: Icon(Icons.check_circle_rounded, color: AppColors.green, size: 18),
        ),
      ),
      const SizedBox(height: 14),
      NeoTextField(
        controller: _emailController,
        labelText: 'College or Personal Email',
        hintText: 'aditya@iitd.ac.in',
        prefixIcon: const Icon(Icons.email_outlined),
      ),
      const SizedBox(height: 14),
      NeoTextField(
        controller: _signupPasswordController,
        labelText: 'Password',
        hintText: 'Create strong password',
        obscureText: true,
        prefixIcon: const Icon(Icons.lock_outline_rounded),
      ),
      const SizedBox(height: 12),
      Row(
        children: [
          Checkbox(
            value: _agreeTerms,
            onChanged: (v) => setState(() => _agreeTerms = v ?? true),
            activeColor: AppColors.yellow,
            checkColor: AppColors.textPrimary,
          ),
          Expanded(
            child: Text(
              'I agree to the Terms, Fair-Play Rules and Anti-Cheat Policy.',
              style: AppTextStyles.bodySmall.copyWith(fontSize: 11),
            ),
          ),
        ],
      ),
      const SizedBox(height: 14),
      NeoButton(
        text: 'Create Account',
        variant: NeoButtonVariant.primary,
        isFullWidth: true,
        height: 48,
        isLoading: isLoading,
        onPressed: _handleSignup,
      ),
    ];
  }
}
