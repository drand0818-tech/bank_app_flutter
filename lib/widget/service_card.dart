import 'package:flutter/material.dart';
import 'package:sbi_bank/screens/user_details_form_screen.dart';

class ServiceCard extends StatelessWidget {
  final String image;
  final String title;
  final String description;

  const ServiceCard({
    super.key,
    required this.image,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width - 32; // padding included

    // Responsive card height
    final cardHeight = screenWidth * 0.52;

    // Button dimensions
    final buttonHeight = screenWidth * 0.12;
    final buttonRadius = buttonHeight / 2;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16), // horizontal spacing
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // 🔹 Image Card
          Card(
            elevation: 3,
            clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxHeight: cardHeight,
                maxWidth: screenWidth, // 👈 wrap image width
              ),
              child: Image.asset(
                image,
                fit: BoxFit.contain,
              ),
            ),
          ),

          SizedBox(height: screenWidth * 0.03),

          // 🔹 Title
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: screenWidth * 0.05,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: screenWidth * 0.02),

          // 🔹 Capsule Button
          SizedBox(
            height: buttonHeight,
            width: screenWidth * 0.4,
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const UserDetailsFormPage(),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1166DD),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(buttonRadius),
                ),
              ),
              child: Text(
                'Click Here',
                style: TextStyle(
                  fontSize: screenWidth * 0.045,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),

          SizedBox(height: screenWidth * 0.06),
        ],
      ),
    );
  }
}
