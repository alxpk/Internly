import 'dart:ui';
import 'package:material_ui/material_ui.dart';
import '../theme/internly_theme.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({
    super.key,
    this.onBack,
    this.onLoginTap,
    this.onCreateAccount,
  });

  final VoidCallback? onBack;
  final VoidCallback? onLoginTap;
  final VoidCallback? onCreateAccount;

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _roleController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _agreedToTerms = false;

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _roleController.dispose();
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
    if (widget.onCreateAccount != null) {
      widget.onCreateAccount!();
    } else {
      Navigator.of(context).pushReplacementNamed('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.sizeOf(context).width >= 768;
    final outerPadding = isDesktop ? 40.0 : 20.0;
    final cardPadding = isDesktop ? 32.0 : 24.0;

    return Scaffold(
      backgroundColor: InternlyColors.backgroundLevel0,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(outerPadding),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Container(
                decoration: BoxDecoration(
                  color: InternlyColors.surfaceContainerLowest,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: InternlyTheme.level1Shadow,
                ),
                clipBehavior: Clip.antiAlias,
                child: Stack(
                  children: [
                    // Subtle decorative top-right blur
                    Positioned(
                      top: 0,
                      right: 0,
                      child: ImageFiltered(
                        imageFilter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
                        child: Container(
                          width: 128,
                          height: 128,
                          decoration: BoxDecoration(
                            color: InternlyColors.primaryFixed.withValues(
                              alpha: 0.20,
                            ),
                            borderRadius: const BorderRadius.only(
                              bottomLeft: Radius.circular(128),
                            ),
                          ),
                        ),
                      ),
                    ),
                    // Subtle decorative bottom-left blur
                    Positioned(
                      bottom: 0,
                      left: 0,
                      child: ImageFiltered(
                        imageFilter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                        child: Container(
                          width: 96,
                          height: 96,
                          decoration: BoxDecoration(
                            color: InternlyColors.tertiaryFixed.withValues(
                              alpha: 0.20,
                            ),
                            borderRadius: const BorderRadius.only(
                              topRight: Radius.circular(96),
                            ),
                          ),
                        ),
                      ),
                    ),

                    // Main card content
                    Padding(
                      padding: EdgeInsets.all(cardPadding),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Header / Back Button
                            SizedBox(
                              width: 40,
                              height: 40,
                              child: IconButton(
                                onPressed: _handleBack,
                                tooltip: 'Go back',
                                style: IconButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  foregroundColor:
                                      InternlyColors.onSurfaceVariant,
                                ),
                                icon: const Icon(Icons.arrow_back, size: 22),
                              ),
                            ),
                            const SizedBox(height: 32),

                            // Titles
                            Text(
                              'Join Internly',
                              style: isDesktop
                                  ? InternlyTextStyles.display
                                  : InternlyTextStyles.displayMobile,
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Start documenting your internship today.',
                              style: InternlyTextStyles.bodyLg,
                            ),
                            const SizedBox(height: 32),

                            // Full Name
                            _RegisterFormField(
                              label: 'Full Name',
                              hintText: 'Jane Doe',
                              icon: Icons.person_outline,
                              controller: _fullNameController,
                              textInputAction: TextInputAction.next,
                            ),
                            const SizedBox(height: 16),

                            // Email Address
                            _RegisterFormField(
                              label: 'Email Address',
                              hintText: 'jane@example.com',
                              icon: Icons.mail_outline,
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.next,
                            ),
                            const SizedBox(height: 16),

                            // Internship Role
                            _RegisterFormField(
                              label: 'Internship Role',
                              hintText: 'e.g. UX Design Intern',
                              icon: Icons.work_outline,
                              controller: _roleController,
                              textInputAction: TextInputAction.next,
                            ),
                            const SizedBox(height: 16),

                            // Password
                            _RegisterFormField(
                              label: 'Password',
                              hintText: '••••••••',
                              icon: Icons.lock_outline,
                              controller: _passwordController,
                              obscureText: true,
                              textInputAction: TextInputAction.done,
                            ),
                            const SizedBox(height: 24),

                            // Terms checkbox
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: Checkbox(
                                    value: _agreedToTerms,
                                    activeColor: InternlyColors.primary,
                                    side: const BorderSide(
                                      color: InternlyColors.outlineVariant,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    onChanged: (value) {
                                      setState(() {
                                        _agreedToTerms = value ?? false;
                                      });
                                    },
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        _agreedToTerms = !_agreedToTerms;
                                      });
                                    },
                                    child: Text.rich(
                                      TextSpan(
                                        style: InternlyTextStyles.bodyMd
                                            .copyWith(
                                              color: InternlyColors
                                                  .onSurfaceVariant,
                                            ),
                                        children: const [
                                          TextSpan(text: 'I agree to the '),
                                          TextSpan(
                                            text: 'Terms and Conditions',
                                            style: TextStyle(
                                              color: InternlyColors.primary,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          TextSpan(text: ' and '),
                                          TextSpan(
                                            text: 'Privacy Policy',
                                            style: TextStyle(
                                              color: InternlyColors.primary,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          TextSpan(text: '.'),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 28), // space-y-md (16) + pt-sm (12)

                            // Submit Button
                            SizedBox(
                              width: double.infinity,
                              child: FilledButton(
                                onPressed: _handleSubmit,
                                style: FilledButton.styleFrom(
                                  backgroundColor: InternlyColors.primaryButton,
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
                                child: const Text('Create Account'),
                              ),
                            ),
                            const SizedBox(height: 32),

                            // Footer Link
                            Center(
                              child: Wrap(
                                alignment: WrapAlignment.center,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  Text(
                                    'Already have an account? ',
                                    style: InternlyTextStyles.bodyMd.copyWith(
                                      color: InternlyColors.onSurfaceVariant,
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap:
                                        widget.onLoginTap ??
                                        () => Navigator.of(
                                          context,
                                        ).pushReplacementNamed('/login'),
                                    child: Text(
                                      'Login',
                                      style: InternlyTextStyles.bodyMd.copyWith(
                                        color: InternlyColors.primary,
                                        fontWeight: FontWeight.w500,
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
      ),
    );
  }
}

class _RegisterFormField extends StatefulWidget {
  const _RegisterFormField({
    required this.label,
    required this.hintText,
    required this.icon,
    required this.controller,
    this.keyboardType,
    this.textInputAction,
    this.obscureText = false,
  });

  final String label;
  final String hintText;
  final IconData icon;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final bool obscureText;

  @override
  State<_RegisterFormField> createState() => _RegisterFormFieldState();
}

class _RegisterFormFieldState extends State<_RegisterFormField> {
  final _focusNode = FocusNode();
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChange);
  }

  void _onFocusChange() {
    if (mounted) {
      setState(() {
        _isFocused = _focusNode.hasFocus;
      });
    }
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label, style: InternlyTextStyles.labelMd),
        const SizedBox(height: 8),
        TextFormField(
          controller: widget.controller,
          focusNode: _focusNode,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          obscureText: widget.obscureText,
          style: InternlyTextStyles.bodyMd,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return '${widget.label} is required';
            }
            return null;
          },
          decoration: InputDecoration(
            hintText: widget.hintText,
            hintStyle: InternlyTextStyles.bodyMd.copyWith(
              color: InternlyColors.outline,
            ),
            prefixIcon: Icon(
              widget.icon,
              size: 20,
              color: InternlyColors.outline,
            ),
            filled: true,
            fillColor: _isFocused
                ? InternlyColors.surfaceContainerLowest
                : InternlyColors.inputBackground,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 14,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.transparent),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: InternlyColors.primary,
                width: 1.5,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: InternlyColors.error),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: InternlyColors.error,
                width: 1.5,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
