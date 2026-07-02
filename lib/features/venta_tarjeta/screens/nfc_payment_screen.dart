import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../../core/constants/routes.dart';

class NfcPaymentScreen extends StatefulWidget {
  final double amount;

  const NfcPaymentScreen({
    Key? key,
    required this.amount,
  }) : super(key: key);

  @override
  State<NfcPaymentScreen> createState() => _NfcPaymentScreenState();
}

class _NfcPaymentScreenState extends State<NfcPaymentScreen>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late AnimationController _handController;
  late Animation<double> _pulseAnimation;
  late Animation<Offset> _handAnimation;

  @override
  void initState() {
    super.initState();
    _setupAnimations();
  }

  void _setupAnimations() {
    _pulseController = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    )..repeat();

    _pulseAnimation = Tween<double>(begin: 1.0, end: 1.5).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.ease),
    );

    _handController = AnimationController(
      duration: Duration(milliseconds: 800),
      vsync: this,
    )..repeat(reverse: true);

    _handAnimation =
        Tween<Offset>(begin: Offset(0, -20), end: Offset(0, 10)).animate(
      CurvedAnimation(parent: _handController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _handController.dispose();
    super.dispose();
  }

  void _onCancel() {
    Navigator.of(context).pushReplacementNamed(Routes.home);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text('Lectura NFC'),
      ),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Amount
                  Text(
                    'Monto a cobrar',
                    style: AppTextStyles.bodyMedium(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Bs. ${widget.amount.toStringAsFixed(2)}',
                    style: AppTextStyles.amountLarge(),
                  ),
                  SizedBox(height: 60),
                  // NFC animation (pulse + hand)
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      // Pulse circles
                      ScaleTransition(
                        scale: _pulseAnimation,
                        child: Opacity(
                          opacity: 1 - (_pulseAnimation.value - 1.0) / 0.5,
                          child: Container(
                            width: 200,
                            height: 200,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppColors.primary,
                                width: 2,
                              ),
                            ),
                          ),
                        ),
                      ),
                      Container(
                        width: 140,
                        height: 140,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primaryLight,
                        ),
                        child: Icon(
                          Icons.nfc,
                          size: 64,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 40),
                  // Hand icon animation
                  SlideTransition(
                    position: _handAnimation,
                    child: Icon(
                      Icons.touch_app,
                      size: 40,
                      color: AppColors.primary,
                    ),
                  ),
                  SizedBox(height: 20),
                  // Instructions
                  Text(
                    'Acerca la tarjeta al teléfono',
                    style: AppTextStyles.headingSmall(),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Mantén la tarjeta cercana por 2-3 segundos',
                    style: AppTextStyles.bodySmall(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Card brands
          Padding(
            padding: EdgeInsets.symmetric(vertical: 24),
            child: Column(
              children: [
                Text(
                  'Tarjetas aceptadas',
                  style: AppTextStyles.bodySmall(
                    color: AppColors.textSecondary,
                  ),
                ),
                SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _CardBrandLogo(
                      color: AppColors.visaBlue,
                      label: 'VISA',
                    ),
                    SizedBox(width: 32),
                    _CardBrandLogo(
                      color: AppColors.mastercardOrange,
                      label: 'MC',
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Cancel button
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: ElevatedButton(
              onPressed: _onCancel,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.error,
              ),
              child: Text('Cancelar'),
            ),
          ),
        ],
      ),
    );
  }
}

class _CardBrandLogo extends StatelessWidget {
  final Color color;
  final String label;

  const _CardBrandLogo({
    required this.color,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 60,
      height: 40,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Center(
        child: Text(
          label,
          style: AppTextStyles.labelSmall(color: Colors.white),
        ),
      ),
    );
  }
}
