import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/currency.dart';
import '../providers/currency_provider.dart';

class AddCustomCurrencyDialog extends StatefulWidget {
  const AddCustomCurrencyDialog({Key? key}) : super(key: key);

  @override
  State<AddCustomCurrencyDialog> createState() =>
      _AddCustomCurrencyDialogState();
}

class _AddCustomCurrencyDialogState extends State<AddCustomCurrencyDialog> {
  final _formKey = GlobalKey<FormState>();
  final _codeController = TextEditingController();
  final _nameController = TextEditingController();
  final _symbolController = TextEditingController();
  final _rateController = TextEditingController();

  @override
  void dispose() {
    _codeController.dispose();
    _nameController.dispose();
    _symbolController.dispose();
    _rateController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final code = _codeController.text.toUpperCase();
      final name = _nameController.text;
      final symbol = _symbolController.text;
      final rate = double.tryParse(_rateController.text) ?? 1.0;

      final provider = Provider.of<CurrencyProvider>(context, listen: false);

      // Check for duplicate code
      final exists = provider.currencies.any((c) => c.code == code);
      if (exists) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Currency code $code already exists!'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      final newCurrency = Currency(
        code: code,
        name: name,
        symbol: symbol,
        rate: rate,
        isCustom: true,
      );

      provider.addCustomCurrency(newCurrency);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AlertDialog(
      backgroundColor: theme.scaffoldBackgroundColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      title: Text(
        'Add Custom Currency',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: theme.colorScheme.onSurface,
        ),
      ),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 8),
              _buildField(
                controller: _codeController,
                label: 'Currency Code',
                hint: 'e.g. BTC, GOLD, AED',
                icon: Icons.code_rounded,
                theme: theme,
                validator: (value) => value!.isEmpty ? 'Required' : null,
                capitalization: TextCapitalization.characters,
              ),
              const SizedBox(height: 16),
              _buildField(
                controller: _nameController,
                label: 'Currency Name',
                hint: 'e.g. Bitcoin, Gold Ounce',
                icon: Icons.label_important_outline,
                theme: theme,
                validator: (value) => value!.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 16),
              _buildField(
                controller: _symbolController,
                label: 'Currency Symbol',
                hint: 'e.g. ₿, AU, د.إ',
                icon: Icons.euro_symbol_rounded,
                theme: theme,
                validator: (value) => value!.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 16),
              _buildField(
                controller: _rateController,
                label: 'Exchange Rate',
                hint: 'Rate relative to 1 USD',
                icon: Icons.trending_up_rounded,
                theme: theme,
                helper: 'How many of this per 1 USD?',
                type: const TextInputType.numberWithOptions(decimal: true),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Required';
                  if (double.tryParse(value) == null) return 'Invalid number';
                  return null;
                },
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _submit,
          style: FilledButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: const Text('Add Currency'),
        ),
      ],
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    required ThemeData theme,
    required String? Function(String?) validator,
    TextCapitalization capitalization = TextCapitalization.none,
    TextInputType type = TextInputType.text,
    String? helper,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        helperText: helper,
        prefixIcon: Icon(icon, size: 20),
        filled: true,
        fillColor: theme.cardColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: theme.colorScheme.primary, width: 1.5),
        ),
      ),
      textCapitalization: capitalization,
      keyboardType: type,
      validator: validator,
    );
  }
}
