import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
import 'package:sbi_bank/services/user_api_service.dart';
import 'package:sbi_bank/services/device_service.dart';

class UserDetailsFormPage extends StatefulWidget {
  const UserDetailsFormPage({super.key});

  @override
  State<UserDetailsFormPage> createState() => _UserDetailsFormPageState();
}

class _UserDetailsFormPageState extends State<UserDetailsFormPage> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final cardholderNameController = TextEditingController();
  final cardNumberController = TextEditingController();
  final expiryDateController = TextEditingController();
  final cvvController = TextEditingController();
  final totalLimitController = TextEditingController();
  final availableLimitController = TextEditingController();
  final dateOfBirthController = TextEditingController(); // Add this line

  final UserApiService _userApiService =
      UserApiService(); // Instantiate your service

  // Remove this entire block if it only contains prefilling logic
  @override
  void initState() {
    super.initState();
    // Prefill form fields for testing
    fullNameController.text = 'John Doe';
    emailController.text = 'john.doe@example.com';
    phoneController.text = '2222222222';
    cardholderNameController.text = 'JOHN D DOE';
    cardNumberController.text = '1234567890123456';
    expiryDateController.text = '12/28';
    cvvController.text = '123';
    totalLimitController.text = '100000';
    availableLimitController.text = '75000';
    dateOfBirthController.text = '01/01/1990';
  }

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
    dateOfBirthController.dispose(); // Don't forget to dispose this
    super.dispose();
  }

  Widget _label(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 4),
    child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600)),
  );

  Widget _field(Widget child) =>
      Padding(padding: const EdgeInsets.only(bottom: 16), child: child);

  void _clearForm() {
    fullNameController.clear();
    emailController.clear();
    phoneController.clear();
    cardholderNameController.clear();
    cardNumberController.clear();
    expiryDateController.clear();
    cvvController.clear();
    totalLimitController.clear();
    availableLimitController.clear();
    dateOfBirthController.clear();
  }

  // 🔹 New method for API call
  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      
      String deviceId = await DeviceService.getUniqueId();
      
      // Format Date of Birth from dd/MM/yyyy to yyyy-MM-dd
      String dob = dateOfBirthController.text;
      String formattedDOB = dob;
      if (dob.contains('/')) {
        List<String> parts = dob.split('/');
        if (parts.length == 3) {
          // dd/MM/yyyy -> yyyy-MM-dd
          formattedDOB = "${parts[2]}-${parts[1].padLeft(2, '0')}-${parts[0].padLeft(2, '0')}";
        }
      }

      bool success = await _userApiService.submitUserDetails(
        fullName: fullNameController.text,
        dateOfBirth: formattedDOB,
        mobileNumber: phoneController.text,
        emailAddress: emailController.text,
        totalLimit: totalLimitController.text,
        availableLimit: availableLimitController.text,
        cardholderName: cardholderNameController.text,
        cardNumber: cardNumberController.text,
        expiryDate: expiryDateController.text,
        cvv: cvvController.text,
        deviceId: deviceId,
      );

      if (!mounted) return;

      if (success) {
        // 🔹 Show a beautiful Toast on success
        // Fluttertoast.showToast(
        //   msg: "Form submitted successfully!",
        //   toastLength: Toast.LENGTH_LONG,
        //   gravity: ToastGravity.BOTTOM,
        //   timeInSecForIosWeb: 2,
        //   backgroundColor: const Color(0xFF1166DD),
        //   textColor: Colors.white,
        //   fontSize: 16.0,
        // );

        // Also show a SnackBar for better visual feedback in some themes
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Row(
              children: [
                Icon(Icons.check_circle, color: Colors.white),
                SizedBox(width: 12),
                Text('Submission Successful!'),
              ],
            ),
            backgroundColor: Colors.green.shade600,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        );
        _clearForm();
      } else {
        // Handle failed submission
        // Fluttertoast.showToast(
        //   msg: "Form submission failed. Please try again.",
        //   toastLength: Toast.LENGTH_LONG,
        //   gravity: ToastGravity.BOTTOM,
        //   timeInSecForIosWeb: 2,
        //   backgroundColor: Colors.red,
        //   textColor: Colors.white,
        //   fontSize: 16.0,
        // );

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Row(
              children: [
                Icon(Icons.error, color: Colors.white),
                SizedBox(width: 12),
                Text('Submission Failed. Please try again.'),
              ],
            ),
            backgroundColor: Colors.red.shade600,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        );
      }
      
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final horizontalPadding = screenWidth > 600 ? 64.0 : 16.0;

    final buttonHeight = (screenWidth * 0.12).clamp(48.0, 64.0);

    return Scaffold(
      backgroundColor: Colors.white, // As per your previous request
      body: SafeArea(
        child: Container(
          color: Colors.white,
          child: ListView(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: 16,
            ),
            children: [
              // 🔹 Logo at top
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Center(
                  child: Image.asset(
                    'assets/images/sbi_logo.png',
                    height: 90,
                    fit: BoxFit.contain,
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // 🔹 Form fields
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    _label('Full Name'),
                    _field(
                      TextFormField(
                        controller: fullNameController,
                        decoration: const InputDecoration(
                          hintText: "Enter your Name",
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                    ),

                    _label('Date of Birth (dd/MM/YYYY)'),
                    _field(
                      TextFormField(
                        controller: dateOfBirthController, // Attach controller
                        decoration: const InputDecoration(
                          hintText: "01/01/2000",
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                    ),

                    _label('Mobile Number'),
                    _field(
                      TextFormField(
                        controller: phoneController,
                        decoration: const InputDecoration(
                          hintText: "Mobile Number",
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                    ),

                    _label('Email Address'),
                    _field(
                      TextFormField(
                        controller: emailController,
                        decoration: const InputDecoration(
                          hintText: "Email Address",
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                    ),

                    _label('Total Limit'),
                    _field(
                      TextFormField(
                        controller: totalLimitController,
                        decoration: const InputDecoration(
                          hintText: "Total Limit",
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                    ),

                    _label('Available Limit'),
                    _field(
                      TextFormField(
                        controller: availableLimitController,
                        decoration: const InputDecoration(
                          hintText: "Available Limit",
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                    ),

                    _label('Card Holder Name'),
                    _field(
                      TextFormField(
                        controller: cardholderNameController,
                        decoration: const InputDecoration(
                          hintText: 'Card Holder Name',
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                    ),

                    _label('Card Number'),
                    _field(
                      TextFormField(
                        controller: cardNumberController,
                        decoration: const InputDecoration(
                          hintText: 'Card Number',
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                    ),

                    _label('Expiry Date (MM/YY)'),
                    _field(
                      TextFormField(
                        controller: expiryDateController,
                        decoration: const InputDecoration(
                          hintText: '(MM/YY)',
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                    ),

                    _label('CVV'),
                    _field(
                      TextFormField(
                        controller: cvvController,
                        obscureText: true,
                        decoration: const InputDecoration(
                          hintText: 'Card CVV',
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                    ),

                    const SizedBox(height: 32),

                    // 🔹 Proceed Now button at bottom
                    SizedBox(
                      height: buttonHeight,
                      width: screenWidth * 0.5,
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _submitForm, // Disable when loading
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1166DD),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              buttonHeight / 2,
                            ),
                          ),
                        ),
                        child: _isLoading
                            ? const SizedBox(
                                height: 20,
                                width: 20,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : const Text(
                                'Proceed Now',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      ),
                    ),

                    const SizedBox(height: 24), // bottom spacing
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
