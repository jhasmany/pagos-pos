import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../../core/constants/routes.dart';

class PermissionsScreen extends StatefulWidget {
  const PermissionsScreen({Key? key}) : super(key: key);

  @override
  State<PermissionsScreen> createState() => _PermissionsScreenState();
}

class _PermissionsScreenState extends State<PermissionsScreen> {
  bool _gpsGranted = false;
  bool _nfcGranted = false;

  void _requestPermissions() {
    // Mock: simulamos que se obtuvieron los permisos
    setState(() {
      _gpsGranted = true;
      _nfcGranted = true;
    });

    // Navegar a Home después de 500ms
    Future.delayed(Duration(milliseconds: 500), () {
      if (mounted) {
        Navigator.of(context).pushReplacementNamed(Routes.home);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Back button
            Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: IconButton(
                  icon: Icon(Icons.arrow_back),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
            ),
            // Logo
            Icon(
              Icons.waves,
              size: 60,
              color: AppColors.primary,
            ),
            SizedBox(height: 24),
            // Title
            Text(
              'Permisos y Usos',
              style: AppTextStyles.headingLarge(),
            ),
            SizedBox(height: 12),
            Text(
              'Para mejor experiencia',
              style: AppTextStyles.bodyMedium(color: AppColors.textSecondary),
            ),
            SizedBox(height: 40),
            // Permissions list
            Expanded(
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: 20),
                children: [
                  _PermissionCard(
                    icon: Icons.location_on,
                    title: 'Ubicación (GPS)',
                    description:
                        'Necesitamos saber tu localidad para validar transacciones permitidas',
                    granted: _gpsGranted,
                  ),
                  SizedBox(height: 16),
                  _PermissionCard(
                    icon: Icons.nfc,
                    title: 'Lector NFC',
                    description:
                        'Lectura segura de tarjetas contactless Visa y Mastercard',
                    granted: _nfcGranted,
                  ),
                ],
              ),
            ),
            // Button
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              child: ElevatedButton(
                onPressed: _requestPermissions,
                child: Text('Obtener ID'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PermissionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final bool granted;

  const _PermissionCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.granted,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: AppColors.primaryLight,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                icon,
                color: AppColors.primary,
                size: 28,
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.headingSmall(),
                  ),
                  SizedBox(height: 4),
                  Text(
                    description,
                    style: AppTextStyles.bodySmall(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            if (granted)
              Icon(
                Icons.check_circle,
                color: AppColors.success,
                size: 24,
              )
            else
              Icon(
                Icons.circle_outlined,
                color: AppColors.border,
                size: 24,
              ),
          ],
        ),
      ),
    );
  }
}
