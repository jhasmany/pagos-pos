import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../../core/constants/routes.dart';

class VentaQrFormScreen extends StatefulWidget {
  const VentaQrFormScreen({Key? key}) : super(key: key);

  @override
  State<VentaQrFormScreen> createState() => _VentaQrFormScreenState();
}

class _VentaQrFormScreenState extends State<VentaQrFormScreen> {
  final _amountController = TextEditingController();
  final _referenceController = TextEditingController();
  String _selectedCurrency = 'Bolivianos';

  @override
  void dispose() {
    _amountController.dispose();
    _referenceController.dispose();
    super.dispose();
  }

  void _onGenerateQr() {
    final amount = _amountController.text;
    final reference = _referenceController.text;

    if (amount.isEmpty || reference.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Por favor completa todos los campos'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    Navigator.of(context).pushNamed(
      Routes.qrDisplay,
      arguments: {
        'amount': double.parse(amount),
        'reference': reference,
        'currency': _selectedCurrency,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Cobro con QR'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Logo
            Center(
              child: Icon(
                Icons.qr_code_2,
                size: 80,
                color: AppColors.primary,
              ),
            ),
            SizedBox(height: 40),
            // Amount field
            Text(
              'Monto a cobrar',
              style: AppTextStyles.headingSmall(),
            ),
            SizedBox(height: 8),
            TextField(
              controller: _amountController,
              keyboardType: TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                hintText: '0.00',
                prefixText: 'Bs. ',
              ),
              style: AppTextStyles.bodyLarge(),
            ),
            SizedBox(height: 24),
            // Reference field
            Text(
              'Referencia',
              style: AppTextStyles.headingSmall(),
            ),
            SizedBox(height: 8),
            TextField(
              controller: _referenceController,
              decoration: InputDecoration(
                hintText: 'Ej. Cobro por servicio...',
              ),
              style: AppTextStyles.bodyLarge(),
            ),
            SizedBox(height: 24),
            // Currency selector
            Text(
              'Moneda',
              style: AppTextStyles.headingSmall(),
            ),
            SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.border),
                borderRadius: BorderRadius.circular(12),
              ),
              child: DropdownButton<String>(
                value: _selectedCurrency,
                isExpanded: true,
                underline: SizedBox(),
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                items: [
                  DropdownMenuItem(
                    value: 'Bolivianos',
                    child: Text('Bolivianos (Bs.)'),
                  ),
                  DropdownMenuItem(
                    value: 'Dolares',
                    child: Text('Dólares (USD)'),
                  ),
                ]
                    .map((item) => DropdownMenuItem(
                          value: item.value,
                          child: item.child,
                        ))
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => _selectedCurrency = value);
                  }
                },
              ),
            ),
            SizedBox(height: 40),
            // Generate QR button
            ElevatedButton(
              onPressed: _onGenerateQr,
              child: Text('Generar QR'),
            ),
          ],
        ),
      ),
    );
  }
}
