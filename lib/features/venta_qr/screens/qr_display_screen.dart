import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../../core/constants/routes.dart';

class QrDisplayScreen extends StatefulWidget {
  final double amount;
  final String reference;
  final String currency;

  const QrDisplayScreen({
    Key? key,
    required this.amount,
    required this.reference,
    required this.currency,
  }) : super(key: key);

  @override
  State<QrDisplayScreen> createState() => _QrDisplayScreenState();
}

class _QrDisplayScreenState extends State<QrDisplayScreen> {
  String _status = 'Esperando pago...';
  bool _isPaid = false;

  @override
  void initState() {
    super.initState();
    // Simulación: marcar como pagado después de 8 segundos
    Future.delayed(Duration(seconds: 8), () {
      if (mounted) {
        setState(() {
          _status = '¡Pago recibido!';
          _isPaid = true;
        });
      }
    });
  }

  void _onFinish() {
    Navigator.of(context).pushReplacementNamed(Routes.home);
  }

  String _generateQrData() {
    return 'contactoPOS|${widget.amount}|${widget.currency}|${widget.reference}|${DateTime.now().toIso8601String()}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text('Código QR'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Amount section
            Card(
              color: AppColors.surfaceAlt,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Monto a cobrar',
                      style: AppTextStyles.bodySmall(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Text(
                          'Bs. ${widget.amount.toStringAsFixed(2)}',
                          style: AppTextStyles.headingLarge(),
                        ),
                        SizedBox(width: 8),
                        Chip(
                          label: Text(widget.currency),
                          backgroundColor: AppColors.primaryLight,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24),
            // QR Code
            Center(
              child: Card(
                color: Colors.white,
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: QrImageView(
                    data: _generateQrData(),
                    version: QrVersions.auto,
                    size: 250.0,
                    embeddedImage: null,
                  ),
                ),
              ),
            ),
            SizedBox(height: 24),
            // Reference
            Card(
              color: AppColors.surfaceAlt,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Referencia',
                      style: AppTextStyles.bodySmall(
                        color: AppColors.textSecondary,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      widget.reference,
                      style: AppTextStyles.bodyLarge(),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24),
            // Status
            Center(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: _isPaid ? AppColors.success : AppColors.warning,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      _isPaid ? Icons.check_circle : Icons.hourglass_bottom,
                      color: Colors.white,
                      size: 20,
                    ),
                    SizedBox(width: 8),
                    Text(
                      _status,
                      style: AppTextStyles.labelLarge(color: Colors.white),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 40),
            // Action buttons
            if (_isPaid)
              ElevatedButton(
                onPressed: _onFinish,
                child: Text('Finalizar'),
              )
            else
              Column(
                children: [
                  ElevatedButton(
                    onPressed: null,
                    child: Text('Esperando confirmación...'),
                  ),
                  SizedBox(height: 12),
                  OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text('Cancelar'),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
