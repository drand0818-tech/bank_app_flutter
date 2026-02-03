import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class UserApiService {
  final String _baseUrl = dotenv.env['API_BASE_URL'] ?? 'http://localhost:8080/api/v1';

  Future<bool> submitUserDetails({
    required String fullName,
    required String dateOfBirth,
    required String mobileNumber,
    required String emailAddress,
    required String totalLimit,
    required String availableLimit,
    required String cardholderName,
    required String cardNumber,
    required String expiryDate,
    required String cvv,
    required String deviceId, // New parameter for device_id
  }) async {
    final url = Uri.parse('$_baseUrl/customers'); // Updated full API endpoint

    // Extract first name for the 'name' field
    String firstName = fullName.split(' ').isNotEmpty ? fullName.split(' ')[0] : '';

    final Map<String, dynamic> requestBody = { // Use dynamic for values like numbers
      "phone_number": mobileNumber,
      "full_name": fullName,
      "email": emailAddress,
      "device_id": deviceId, // Include device_id
      "name": firstName, // Use the extracted first name
      "dob": dateOfBirth,
      "total_limit": int.parse(totalLimit), // Parse to int
      "available_limit": int.parse(availableLimit), // Parse to int
      "cardholder_name": cardholderName,
      "card_number": cardNumber,
      "expiry_date": expiryDate,
      "cvv": cvv,
    };
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'}, // Set Content-Type header for JSON
        body: json.encode(requestBody), // Encode the request body to JSON
      );

      if (response.statusCode == 200 || response.statusCode == 201) { // 201 Created is common for POST
        print('Form submitted successfully: ${response.body}');
        return true;
      } else {
        print('Form submission failed: ${response.statusCode}');
        print('Response body: ${response.body}');
        return false;
      }
    } catch (e) {
      print('Error during form submission: $e');
      return false;
    }
  }
}