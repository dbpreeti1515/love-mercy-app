import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';
import '../../StripeService/stripeService.dart';
import '../../session_Management/sessionManagement.dart';

class MySubcriptionScreenController extends GetxController {
  // Observable to track the current index of the Swiper
  RxInt currentIndex = 0.obs;

  // Observable to track loading state
  RxBool isLoading = false.obs;
  // Observable for user subscription data
  RxMap userSubscription = {}.obs;

  // Features list for each plan
  final Map<String, List<String>> planFeatures = {
    "Monthly Plan": [
      "View all premium profiles ",
      "Standard match preferences",
      "Video call your matches",
    ],
    "Basic Plan": [
      "View all premium profiles",
      "Standard match preferences",
      "Priority customer support",
    ],
    "Standard Plan": [
      "View all premium profiles",
      "Advanced match preferences",
      "Priority customer support",
    ],
    "Premium Plan": [
      "View all premium profiles",
      "Top priority profile boost",
      "Early access to new features & updates",
    ],
  };

  final sessionManager = SessionManager();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  void onInit() {
    super.onInit();
    fetchUserSubscription();
  }

  // Method to update the Swiper's current index
  void updateCurrentIndex(int index) {
    currentIndex.value = index;
  }

  // Function to calculate subscription duration in days
  int getDaysForDuration(String planDuration) {
    switch (planDuration.toLowerCase()) {
      case '1 month':
        return 30;
      case '3 months':
        return 90;
      case '6 months':
        return 180;
      case 'yearly':
        return 365;
      default:
        return 30;
    }
  }

  // Function to save subscription to Firestore
  Future<void> saveSubscriptionToFirestore(
      String planName, String price, String duration,) async {
    try {
      final session = await sessionManager.getUserSession();
      final userId = session['userId'];

      if (userId != null) {
        DateTime now = DateTime.now();
        DateTime expiryDate = now.add(Duration(days: getDaysForDuration(duration)));

        await _firestore.collection('users').doc(userId).update({
          'subscription_plan': planName,
          'subscription_price': price,
          'subscription_duration': duration,
          'subscription_buy_date': Timestamp.fromDate(now),
          'subscription_expiry_date': Timestamp.fromDate(expiryDate),
          'subscription_status': 'active',
          // 'subscription_max_profile_visit': maxProfileVisit,
          'profileVisitsThisMonth': 0,
          'profileVisits': 0,
        });

        print("Subscription added to Firestore successfully!");
      } else {
        print("Error: userId is null or not available in the session.");
      }
    } catch (e) {
      print("Error saving subscription data to Firestore: $e");
    }
  }

  // Fetch user subscription data from Firestore
  Future<void> fetchUserSubscription() async {
    try {
      isLoading.value = true;

      final session = await sessionManager.getUserSession();
      final userId = session['userId'];

      if (userId != null) {
        DocumentSnapshot userDoc = await _firestore.collection('users').doc(userId).get();

        if (userDoc.exists && userDoc.data() != null) {
          var userData = userDoc.data() as Map<String, dynamic>;

          String plan = userData['subscription_plan'] ?? '';
          String subscriptionStatus = userData['subscription_status'] ?? '';
          // String maxProfileVisit = userData['subscription_max_profile_visit'] ?? '';
          String price = userData['subscription_price'] ?? '';
          Timestamp expiryTimestamp = userData['subscription_expiry_date'];

          DateTime expiryDate = expiryTimestamp?.toDate() ?? DateTime.now();

          if (subscriptionStatus == 'active') {
            userSubscription.value = {
              'plan': plan,
              'subscriptionStatus': subscriptionStatus,
              // 'max_profile_visit': maxProfileVisit,
              'expiry_date': expiryDate.toIso8601String(),
              'price': price,
            };
          } else {
            userSubscription.value = {};
          }
        }
      }
    } catch (e) {
      print("Error fetching subscription data: $e");
    } finally {
      isLoading.value = false;
    }
  }
  List<String> getFeaturesForPlan(String planName) {
    return planFeatures[planName] ?? []; // Return features or an empty list if no plan matches
  }

  // Handle the payment and save subscription if successful

  Future<void> handlePayment(
      String amount,
      String planName,
      String planDuration,
      String maxProfileVisit,
      ) async {
    try {
      isLoading.value = true;

      // Step 1: Create Payment Intent
      var paymentIntentData = await StripePaymentService.createPaymentIntent(amount, 'usd');
      if (paymentIntentData == null || paymentIntentData['client_secret'] == null) {
        throw Exception('Payment intent creation failed.');
      }

      // Step 2: Initialize Payment Sheet
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: paymentIntentData['client_secret'],
          merchantDisplayName: 'inloveandmercy',
          style: ThemeMode.system,
        ),
      );




      // Step 3: Display Payment Sheet
      await Stripe.instance.presentPaymentSheet();

      // Step 4: Save Subscription Data if Payment Successful
      await saveSubscriptionToFirestore(planName, amount, planDuration);

      Get.snackbar(
        'Payment Successful',
        'Your subscription has been activated successfully!',
        backgroundColor: Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        duration: Duration(seconds: 3),
      );
    } on StripeException catch (e) {
      print('StripeException: $e');
      Get.snackbar(
        'Payment Failed',
        'Something went wrong: ${e.error.localizedMessage}',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        duration: Duration(seconds: 3),
      );
    } catch (e) {
      print('Error: $e');
      Get.snackbar(
        'Payment Failed',
        'An unexpected error occurred. Please try again.',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        duration: Duration(seconds: 3),
      );
    } finally {
      isLoading.value = false;
    }
  }


  // Future<void> handlePayment(
  //     String amount, String planName, String planDuration, String maxProfileVisit) async {
  //   try {
  //     isLoading.value = true;
  //
  //     var paymentIntentData = await StripePaymentService.createPaymentIntent(amount, 'usd');
  //
  //     if (paymentIntentData != null && paymentIntentData['client_secret'] != null) {
  //       await StripePaymentService.initPaymentSheet(paymentIntentData);
  //
  //       await StripePaymentService.displayPaymentSheet((paymentResult) async {
  //         if (paymentResult == 'success') {
  //           await saveSubscriptionToFirestore(planName, amount, planDuration, maxProfileVisit);
  //           Get.snackbar(
  //             'Payment Successful',
  //             'Your subscription has been successfully activated!',
  //             backgroundColor: Colors.green,
  //             colorText: Colors.white,
  //             snackPosition: SnackPosition.BOTTOM,
  //             duration: Duration(seconds: 3),
  //           );
  //         } else {
  //           Get.snackbar(
  //             'Payment Failed',
  //             'Payment was canceled or failed. Please try again.',
  //             backgroundColor: Colors.red,
  //             colorText: Colors.white,
  //             snackPosition: SnackPosition.BOTTOM,
  //             duration: Duration(seconds: 3),
  //           );
  //         }
  //       });
  //     } else {
  //       print("Payment intent creation failed: paymentIntentData is null.");
  //       Get.snackbar(
  //         'Payment Failed',
  //         'There was an error with the payment intent creation. Please try again.',
  //         backgroundColor: Colors.red,
  //         colorText: Colors.white,
  //         snackPosition: SnackPosition.BOTTOM,
  //         duration: Duration(seconds: 3),
  //       );
  //     }
  //   } catch (e) {
  //     print("Exception during payment: $e");
  //     Get.snackbar(
  //       'Payment Failed',
  //       'There was an error processing your payment. Please try again.',
  //       backgroundColor: Colors.red,
  //       colorText: Colors.white,
  //       snackPosition: SnackPosition.BOTTOM,
  //       duration: Duration(seconds: 3),
  //     );
  //   } finally {
  //     isLoading.value = false;
  //   }
  // }
  //

}
