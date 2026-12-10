import 'package:material_ui/material_ui.dart';
import '../theme/internly_theme.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({
    super.key,
    this.onGetStarted,
    this.onLogin,
  });

  final VoidCallback? onGetStarted;
  final VoidCallback? onLogin;

  static const String _logoUrl =
      'https://lh3.googleusercontent.com/aida/AEtjO1UqtmMaeDumNvVIUTCdtRCfEqn5eRvCML2JiMpCBnNea530cGWD9uG_KDyGnBKq35dnsl6ov_qBy03oUD_d0L6Ocb5JpzUs_XhgVLsogaHMYLHK9LLS7rSyIR-J-VISw30avPhsO2vqVozv9o_KkCJ8DwzY8UtjlG-_sfX6Bdxl998JQiLYVkGnYGkWDk_4C2d_6GX5LJyjF8kI2hYvaDnzcFg5kpEwUDI8I_KuIT-ebofYiKC50HTXfSo';

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.sizeOf(context).width >= 768;
    final horizontalMargin = isDesktop ? 40.0 : 20.0;

    return Scaffold(
      backgroundColor: InternlyColors.backgroundLevel0,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalMargin,
              vertical: 32,
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Logo (h-24 w-24 mb-md + gap-xl)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: SizedBox(
                      width: 96,
                      height: 96,
                      child: Image.network(
                        _logoUrl,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            decoration: BoxDecoration(
                              color: InternlyColors.primaryFixed.withValues(
                                alpha: 0.45,
                              ),
                              borderRadius: BorderRadius.circular(24),
                            ),
                            alignment: Alignment.center,
                            child: const Icon(
                              Icons.menu_book_rounded,
                              size: 48,
                              color: InternlyColors.primary,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Headline
                  const Text(
                    'Hey intern lets write our daily intern day',
                    textAlign: TextAlign.center,
                    style: InternlyTextStyles.headlineLg,
                  ),
                  const SizedBox(height: 56), // gap-xl (32) + mt-lg (24)

                  // Actions
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed:
                          onGetStarted ??
                          () => Navigator.of(context).pushNamed('/register'),
                      style: FilledButton.styleFrom(
                        backgroundColor: InternlyColors.primary,
                        foregroundColor: InternlyColors.onPrimary,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 16,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        textStyle: InternlyTextStyles.labelMd.copyWith(
                          color: InternlyColors.onPrimary,
                        ),
                      ),
                      child: const Text('Get Started'),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextButton(
                    onPressed:
                        onLogin ??
                        () => Navigator.of(context).pushNamed('/login'),
                    style: TextButton.styleFrom(
                      foregroundColor: InternlyColors.secondary,
                      textStyle: InternlyTextStyles.bodyMd,
                    ),
                    child: const Text('Already have account? Login'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
