import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:http/http.dart' as http;

class StripePaymentService {
  static Map<String, dynamic>? paymentIntentData;

  // Function to create payment intent
  static Future<Map<String, dynamic>?> createPaymentIntent(String amount, String currency) async {
    try {
      Map<String, dynamic> body = {
        'amount': calculateAmount(amount),
        'currency': currency,
        'payment_method_types[]': 'card'
      };

      var response = await http.post(
        Uri.parse('https://api.stripe.com/v1/payment_intents'),
        body: body,
        headers: {
          'Authorization': "Bearer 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",
          'Content-Type': 'application/x-www-form-urlencoded'
        },
      );

      // Check the status of the response
      if (response.statusCode == 200) {
        // Parse the response
        Map<String, dynamic> responseData = json.decode(response.body);
        return responseData;  // Return the payment intent data
      } else {
        print("Error creating payment intent: ${response.body}");
        return null;  // Return null if the API call fails
      }
    } catch (e) {
      print("Exception during payment intent creation: $e");
      return null;
    }
  }

  // Function to calculate amount (convert to cents)
  static String calculateAmount(String amount) {
    final price = int.parse(amount) * 100; // Stripe expects the amount in cents
    return price.toString();
  }

  // Function to initialize and present the payment sheet
  static Future<void> displayPaymentSheet(Function(String) onPaymentResult) async {
    try {
      await Stripe.instance.presentPaymentSheet(
        options: PaymentSheetPresentOptions(
          timeout: 20,
        ),
      );

      // If payment is successful, call the callback with 'success'
      onPaymentResult('success');
    } catch (e) {
      print("Error displaying payment sheet: $e");
      onPaymentResult('failed');  // If there's an error or cancellation, return 'failed'
    }
  }

  // Function to initialize the payment sheet
  static Future<void> initPaymentSheet(Map<String, dynamic> paymentIntentData) async {
    try {
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
            paymentIntentClientSecret: paymentIntentData['client_secret'],
            googlePay: PaymentSheetGooglePay(merchantCountryCode: 'US'),
            merchantDisplayName: 'catlin', // Replace with your actual business name
            style: ThemeMode.system
        ),
      );
    } catch (e) {
      print("Error initializing payment sheet: $e");
    }
  }
}
