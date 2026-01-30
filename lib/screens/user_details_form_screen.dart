import 'package:flutter/material.dart';

class UserDetailsFormPage extends StatefulWidget {
  const UserDetailsFormPage({super.key});

  @override
  State<UserDetailsFormPage> createState() => _UserDetailsFormPageState();
}

class _UserDetailsFormPageState extends State<UserDetailsFormPage> {
  final _formKey = GlobalKey<FormState>();

  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final cardholderNameController = TextEditingController();
  final cardNumberController = TextEditingController();
  final expiryDateController = TextEditingController();
  final cvvController = TextEditingController();
  final totalLimitController = TextEditingController();
  final availableLimitController = TextEditingController();

  @override
  void dispose() {
    fullNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    cardholderNameController.dispose();
    cardNumberController.dispose();
    expiryDateController.dispose();
    cvvController.dispose();
    totalLimitController.dispose();
    availableLimitController.dispose();
    super.dispose();
  }

  bool _isValidExpiry(String value) {
    try {
      final parts = value.split('/');
      if (parts.length != 2) return false;
      final month = int.parse(parts[0]);
      final year = int.parse(parts[1]) + 2000;
      final lastDate = DateTime(year, month + 1, 0);
      return month >= 1 && month <= 12 && lastDate.isAfter(DateTime.now());
    } catch (_) {
      return false;
    }
  }

  Widget _label(String text) => Text(
    text,
    style: const TextStyle(fontWeight: FontWeight.w600),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _formKey,
        child: MediaQuery.removePadding(
          context: context,
          removeTop: true,
          child: ListView(
            children: [
              // LOGO (no space above)
              Center(
                child: Image.asset(
                  'assets/images/sbi_logo.png',
                  height: 100,
                  fit: BoxFit.contain,
                ),
              ),

              _label('Full Name'),
              TextFormField(
                controller: fullNameController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
              ),

              _label('Email Address'),
              TextFormField(
                controller: emailController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
              ),

              _label('Mobile Number'),
              TextFormField(
                controller: phoneController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
              ),

              _label('Cardholder Name'),
              TextFormField(
                controller: cardholderNameController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
              ),

              _label('Card Number'),
              TextFormField(
                controller: cardNumberController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
              ),

              _label('Expiry Date (MM/YY)'),
              TextFormField(
                controller: expiryDateController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
                validator: (v) =>
                v != null && _isValidExpiry(v) ? null : 'Invalid expiry',
              ),

              _label('CVV'),
              TextFormField(
                controller: cvvController,
                obscureText: true,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
              ),

              _label('Total Limit'),
              TextFormField(
                controller: totalLimitController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
              ),

              _label('Available Limit'),
              TextFormField(
                controller: availableLimitController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
              ),

              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Form submitted successfully'),
                      ),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1166DD),
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.zero,
                  ),
                ),
                child: const Text('Submit'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
