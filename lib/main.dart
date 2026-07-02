import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'core/constants/routes.dart';
import 'features/onboarding/screens/splash_screen.dart';
import 'features/onboarding/screens/onboarding_screen.dart';
import 'features/onboarding/screens/permissions_screen.dart';
import 'features/home/screens/home_screen.dart';
import 'features/venta_tarjeta/screens/amount_screen.dart';
import 'features/venta_tarjeta/screens/nfc_payment_screen.dart';
import 'features/venta_qr/screens/qr_form_screen.dart';
import 'features/venta_qr/screens/qr_display_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'pagosPOS',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.light,
      debugShowCheckedModeBanner: false,
      initialRoute: Routes.splash,
      routes: {
        Routes.splash: (context) => SplashScreen(),
        Routes.onboarding: (context) => OnboardingScreen(),
        Routes.permissions: (context) => PermissionsScreen(),
        Routes.home: (context) => HomeScreen(),
        Routes.ventaTarjetaAmount: (context) => VentaTarjetaAmountScreen(),
        Routes.ventaQrForm: (context) => VentaQrFormScreen(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == Routes.nfcPayment) {
          final amount = settings.arguments as double;
          return MaterialPageRoute(
            builder: (context) => NfcPaymentScreen(amount: amount),
          );
        } else if (settings.name == Routes.qrDisplay) {
          final args = settings.arguments as Map<String, dynamic>;
          return MaterialPageRoute(
            builder: (context) => QrDisplayScreen(
              amount: args['amount'],
              reference: args['reference'],
              currency: args['currency'],
            ),
          );
        }
        return null;
      },
    );
  }
}
