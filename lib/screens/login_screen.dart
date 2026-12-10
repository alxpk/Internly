import 'package:material_ui/material_ui.dart';
import '../theme/internly_theme.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({
    super.key,
    this.onBack,
    this.onRegisterTap,
    this.onForgotPasswordTap,
    this.onLogin,
  });

  final VoidCallback? onBack;
  final VoidCallback? onRegisterTap;
  final VoidCallback? onForgotPasswordTap;
  final VoidCallback? onLogin;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleBack() {
    if (widget.onBack != null) {
      widget.onBack!();
      return;
    }
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    } else {
      Navigator.of(context).pushReplacementNamed('/');
    }
  }

  void _handleSubmit() {
    if (widget.onLogin != null) {
      widget.onLogin!();
    } else {
      Navigator.of(context).pushReplacementNamed('/home');
    }
  }

  InputDecoration _inputDecoration({
    required String hintText,
    required IconData icon,
  }) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: InternlyTextStyles.bodyMd.copyWith(
        color: InternlyColors.secondaryFixedDim,
      ),
      prefixIcon: Icon(icon, size: 20, color: InternlyColors.secondary),
      filled: true,
      fillColor: InternlyColors.inputBackground,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(
          color: InternlyColors.primaryButton,
          width: 2,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: InternlyColors.error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: InternlyColors.error, width: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: InternlyColors.backgroundLevel0,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // Top Navigation / Header
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 448),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      onPressed: _handleBack,
                      tooltip: 'Go back',
                      style: IconButton.styleFrom(
                        foregroundColor: InternlyColors.secondary,
                      ),
                      icon: const Icon(Icons.arrow_back),
                    ),
                    Text(
                      'Internly',
                      style: InternlyTextStyles.displayMobile.copyWith(
                        color: InternlyColors.primary,
                      ),
                    ),
                    const SizedBox(width: 40),
                  ],
                ),
              ),

              // Main Content Canvas
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 448),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Header Text
                          const Text(
                            'Welcome Back',
                            textAlign: TextAlign.center,
                            style: InternlyTextStyles.headlineLg,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Sign in to continue your journey.',
                            textAlign: TextAlign.center,
                            style: InternlyTextStyles.bodyMd.copyWith(
                              color: InternlyColors.secondary,
                            ),
                          ),
                          const SizedBox(height: 32),

                          // Login Form Card
                          Container(
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              color: InternlyColors.surfaceContainerLowest,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: InternlyTheme.level1Shadow,
                            ),
                            child: Form(
                              key: _formKey,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  // Email Input
                                  const Text(
                                    'Email',
                                    style: InternlyTextStyles.labelMd,
                                  ),
                                  const SizedBox(height: 4),
                                  TextFormField(
                                    controller: _emailController,
                                    keyboardType: TextInputType.emailAddress,
                                    textInputAction: TextInputAction.next,
                                    style: InternlyTextStyles.bodyMd,
                                    validator: (value) {
                                      if (value == null ||
                                          value.trim().isEmpty) {
                                        return 'Email is required';
                                      }
                                      return null;
                                    },
                                    decoration: _inputDecoration(
                                      hintText: 'student@university.edu',
                                      icon: Icons.mail_outline,
                                    ),
                                  ),
                                  const SizedBox(height: 16),

                                  // Password Input
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text(
                                        'Password',
                                        style: InternlyTextStyles.labelMd,
                                      ),
                                      GestureDetector(
                                        onTap: widget.onForgotPasswordTap ?? () {},
                                        child: Text(
                                          'Forgot Password?',
                                          style: InternlyTextStyles.labelMd
                                              .copyWith(
                                                color: InternlyColors.primary,
                                              ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  TextFormField(
                                    controller: _passwordController,
                                    obscureText: true,
                                    textInputAction: TextInputAction.done,
                                    style: InternlyTextStyles.bodyMd,
                                    validator: (value) {
                                      if (value == null ||
                                          value.trim().isEmpty) {
                                        return 'Password is required';
                                      }
                                      return null;
                                    },
                                    decoration: _inputDecoration(
                                      hintText: '••••••••',
                                      icon: Icons.lock_outline,
                                    ),
                                  ),
                                  const SizedBox(height: 28), // gap-md (16) + mt-sm (12)

                                  // Submit Button
                                  FilledButton(
                                    onPressed: _handleSubmit,
                                    style: FilledButton.styleFrom(
                                      backgroundColor:
                                          InternlyColors.primaryButton,
                                      foregroundColor: InternlyColors.onPrimary,
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 14,
                                        horizontal: 16,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      textStyle: InternlyTextStyles.labelMd
                                          .copyWith(
                                            color: InternlyColors.onPrimary,
                                          ),
                                    ),
                                    child: const Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text('Login'),
                                        SizedBox(width: 8),
                                        Icon(Icons.arrow_forward, size: 18),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 24), // gap-md (16) + mt-xs (8)

                                  // Register link
                                  Center(
                                    child: Wrap(
                                      alignment: WrapAlignment.center,
                                      crossAxisAlignment:
                                          WrapCrossAlignment.center,
                                      children: [
                                        Text(
                                          "Don't have an account? ",
                                          style: InternlyTextStyles.bodyMd
                                              .copyWith(
                                                color: InternlyColors.secondary,
                                              ),
                                        ),
                                        GestureDetector(
                                          onTap:
                                              widget.onRegisterTap ??
                                              () => Navigator.of(
                                                context,
                                              ).pushReplacementNamed(
                                                '/register',
                                              ),
                                          child: Text(
                                            'Register',
                                            style: InternlyTextStyles.bodyMd
                                                .copyWith(
                                                  color: InternlyColors.primary,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                          ),
                                        ),
                                      ],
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
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
