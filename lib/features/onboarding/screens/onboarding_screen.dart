import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../../core/constants/routes.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late PageController _pageController;
  int _currentPage = 0;

  final List<OnboardingPage> _pages = [
    OnboardingPage(
      title: 'Bienvenido a PagosPOS',
      description:
          'Acepta pagos de tarjetas contactless con total seguridad en segundos',
      icon: Icons.payment,
    ),
    OnboardingPage(
      title: 'NFC & QR',
      description: 'Dos formas fáciles y rápidas de cobrar a tus clientes',
      icon: Icons.qr_code_2,
    ),
    OnboardingPage(
      title: 'Conciliación Automática',
      description: 'Tus transacciones se sincronizan en tiempo real',
      icon: Icons.sync,
    ),
    OnboardingPage(
      title: 'Historial Completo',
      description: 'Acceso a todas tus transacciones y reportes detallados',
      icon: Icons.history,
    ),
    OnboardingPage(
      title: '¡Listo para empezar!',
      description: 'Configura los permisos necesarios y comienza a cobrar',
      icon: Icons.check_circle,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goToPermissions() {
    Navigator.of(context).pushReplacementNamed(Routes.permissions);
  }

  void _skipOnboarding() {
    Navigator.of(context).pushReplacementNamed(Routes.permissions);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Logo at top
            Padding(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Icon(
                Icons.waves,
                size: 40,
                color: AppColors.primary,
              ),
            ),
            // PageView
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() => _currentPage = index);
                },
                itemCount: _pages.length,
                itemBuilder: (context, index) {
                  return OnboardingPageWidget(page: _pages[index]);
                },
              ),
            ),
            // Page indicator
            Padding(
              padding: EdgeInsets.symmetric(vertical: 32),
              child: SmoothPageIndicator(
                controller: _pageController,
                count: _pages.length,
                effect: ExpandingDotsEffect(
                  activeDotColor: AppColors.primary,
                  dotColor: AppColors.border,
                  dotHeight: 8,
                  dotWidth: 8,
                  spacing: 6,
                ),
              ),
            ),
            // Bottom buttons
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: _skipOnboarding,
                      child: Text(
                        'Omitir',
                        style: AppTextStyles.labelLarge(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _currentPage == _pages.length - 1
                          ? _goToPermissions
                          : () {
                              _pageController.nextPage(
                                duration: Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            },
                      child: Text(
                        _currentPage == _pages.length - 1
                            ? 'Comenzar'
                            : 'Continuar',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class OnboardingPage {
  final String title;
  final String description;
  final IconData icon;

  OnboardingPage({
    required this.title,
    required this.description,
    required this.icon,
  });
}

class OnboardingPageWidget extends StatelessWidget {
  final OnboardingPage page;

  const OnboardingPageWidget({Key? key, required this.page}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            page.icon,
            size: 80,
            color: AppColors.primary,
          ),
          SizedBox(height: 32),
          Text(
            page.title,
            textAlign: TextAlign.center,
            style: AppTextStyles.headingLarge(),
          ),
          SizedBox(height: 16),
          Text(
            page.description,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyMedium(color: AppColors.textSecondary),
          ),
        ],
      ),
    );
  }
}
