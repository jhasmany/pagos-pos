import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/text_styles.dart';
import '../../../core/constants/routes.dart';

class VentaTarjetaAmountScreen extends StatefulWidget {
  const VentaTarjetaAmountScreen({Key? key}) : super(key: key);

  @override
  State<VentaTarjetaAmountScreen> createState() =>
      _VentaTarjetaAmountScreenState();
}

class _VentaTarjetaAmountScreenState extends State<VentaTarjetaAmountScreen> {
  String _amount = '0';

  void _onNumpadPressed(String value) {
    setState(() {
      if (value == '⌫') {
        _amount = _amount.length > 1
            ? _amount.substring(0, _amount.length - 1)
            : '0';
      } else if (value == '.') {
        if (!_amount.contains('.')) {
          _amount += value;
        }
      } else {
        if (_amount == '0' && value != '.') {
          _amount = value;
        } else {
          _amount += value;
        }
      }
    });
  }

  void _onCobrar() {
    double amount = double.tryParse(_amount) ?? 0;
    if (amount > 0) {
      Navigator.of(context).pushNamed(
        Routes.nfcPayment,
        arguments: amount,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Realizar venta'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Column(
        children: [
          // Tabs (mock)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          color: AppColors.primary,
                          width: 2,
                        ),
                      ),
                    ),
                    child: Center(
                      child: Text(
                        'Teclado',
                        style: AppTextStyles.labelLarge(),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: AppColors.border),
                      ),
                    ),
                    child: Center(
                      child: Text(
                        'Calculadora',
                        style: AppTextStyles.labelLarge(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: AppColors.border),
                      ),
                    ),
                    child: Center(
                      child: Text(
                        'Tarifa',
                        style: AppTextStyles.labelLarge(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Amount display
          Padding(
            padding: EdgeInsets.symmetric(vertical: 32),
            child: Column(
              children: [
                Text(
                  'Bs.',
                  style: AppTextStyles.bodyMedium(
                    color: AppColors.textSecondary,
                  ),
                ),
                Text(
                  _amount,
                  style: AppTextStyles.amountLarge(),
                ),
              ],
            ),
          ),
          // Numpad
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: GridView.count(
                crossAxisCount: 3,
                childAspectRatio: 1.2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                children: _buildNumpadButtons(),
              ),
            ),
          ),
          // Cobrar button
          Padding(
            padding: EdgeInsets.all(20),
            child: ElevatedButton(
              onPressed: _amount != '0' ? _onCobrar : null,
              child: Text('Cobrar'),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildNumpadButtons() {
    final buttons = [
      '1', '2', '3',
      '4', '5', '6',
      '7', '8', '9',
      '.', '0', '⌫',
    ];

    return buttons
        .map((btn) => _NumpadButton(
              label: btn,
              onPressed: () => _onNumpadPressed(btn),
            ))
        .toList();
  }
}

class _NumpadButton extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;

  const _NumpadButton({
    required this.label,
    required this.onPressed,
  });

  @override
  State<_NumpadButton> createState() => __NumpadButtonState();
}

class __NumpadButtonState extends State<_NumpadButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 100),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) {
        _controller.reverse();
        widget.onPressed();
      },
      onTapCancel: () => _controller.reverse(),
      child: ScaleTransition(
        scale: Tween<double>(begin: 1.0, end: 0.9)
            .animate(CurvedAnimation(parent: _controller, curve: Curves.ease)),
        child: Card(
          color: AppColors.surface,
          child: Center(
            child: Text(
              widget.label,
              style: AppTextStyles.headingSmall(),
            ),
          ),
        ),
      ),
    );
  }
}
