import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import '../../StripeService/stripeService.dart';
import '../../session_Management/sessionManagement.dart';
import 'dart:io';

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
  final InAppPurchase _iap = InAppPurchase.instance;
  List<ProductDetails> products = [];
  bool available = false;

  // Updated product IDs based on your provided product details
  final Set<String> _kProductIds = {
    'InloveMercy_MonthlyPlan_20',   // Monthly Plan (Consumable)
    'Standard_Plan_LoveandMercy',    // Premium Plan (Non-Consumable)
    'LoveMercyPlan',                 // Standard Plan (Consumable)
  };

  // Method to initialize the store for iOS purchases
  Future<void> initStore() async {
    available = await _iap.isAvailable();
    if (!available) return;

    final response = await _iap.queryProductDetails(_kProductIds);
    if (response.error != null) {
      print("IAP error: ${response.error!.message}");
      return;
    }

    products = response.productDetails;
  }

  // Method to buy Apple product
  Future<void> buyAppleProduct(String productId) async {
    final product = products.firstWhere((p) => p.id == productId);
    final purchaseParam = PurchaseParam(productDetails: product);
    await _iap.buyNonConsumable(purchaseParam: purchaseParam);
  }

  // Method to get the product ID based on the plan name
  String _getProductIdFromPlan(String planName) {
    switch (planName.toLowerCase()) {
      case 'standard plan':
        return 'LoveMercyPlan';
      case 'premium plan':
        return 'Standard_Plan_LoveandMercy';
      case 'monthly plan':
        return 'InloveMercy_MonthlyPlan_20';
      default:
        return '';
    }
  }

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
      String planName, String price, String duration) async {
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
          String price = userData['subscription_price'] ?? '';
          Timestamp expiryTimestamp = userData['subscription_expiry_date'];

          DateTime expiryDate = expiryTimestamp?.toDate() ?? DateTime.now();

          if (subscriptionStatus == 'active') {
            userSubscription.value = {
              'plan': plan,
              'subscriptionStatus': subscriptionStatus,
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

  // Separate method to handle payment for iOS (In-App Purchase)
  Future<void> handleIOSPayment(String amount, String planName, String planDuration) async {
    isLoading.value = true;

    try {
      await initStore(); // Initialize store and fetch product details

      String productId = _getProductIdFromPlan(planName);
      if (productId.isEmpty) throw Exception("Invalid plan name");

      // Listen to purchase updates using purchaseStream
      _iap.purchaseStream.listen((purchases) async {
        for (var purchase in purchases) {
          // Handle pending purchase: Complete it first before proceeding with the new one
          if (purchase.productID == productId && purchase.status == PurchaseStatus.pending) {
            print("Pending purchase detected for product: $productId. Completing purchase.");
            await _iap.completePurchase(purchase);
          }

          // Handle successful purchase
          if (purchase.productID == productId && purchase.status == PurchaseStatus.purchased) {
            print("Purchase successful for product: $productId");

            // Complete the successful purchase
            await _iap.completePurchase(purchase);

            // Save subscription to Firestore after successful purchase
            await saveSubscriptionToFirestore(planName, amount, planDuration);

            // Show success message
            Get.snackbar(
              'Purchase Complete (iOS)',
              'Subscription activated via Apple In-App Purchase!',
              backgroundColor: Colors.green,
              colorText: Colors.white,
              snackPosition: SnackPosition.BOTTOM,
            );
          }

          // Handle any errors that might occur
          if (purchase.status == PurchaseStatus.error) {
            print("Error with purchase: ${purchase.error}");

            // Handle storekit_duplicate_product_object error
            if (purchase.error?.code == 'storekit_duplicate_product_object') {
              Get.snackbar(
                "Payment Error",
                "There is a pending transaction for the same product. Please either wait for it to finish or manually complete the previous purchase.",
                backgroundColor: Colors.red,
                colorText: Colors.white,
                snackPosition: SnackPosition.BOTTOM,
                duration: Duration(seconds: 5),
              );
            } else {
              // General payment error snackbar
              Get.snackbar(
                'Payment Failed',
                'An error occurred during the payment process. Please try again.',
                backgroundColor: Colors.red,
                colorText: Colors.white,
                snackPosition: SnackPosition.BOTTOM,
              );
            }
          }
        }
      });

      // Proceed with the new purchase if no pending purchase exists
      await buyAppleProduct(productId);

    } catch (e) {
      print('Payment Error (iOS): $e');
      // Handle errors
      Get.snackbar(
        'Payment Failed',
        'An error occurred during the payment process. Please try again.',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Separate method to handle payment for Android (Stripe)
  Future<void> handleAndroidPayment(String amount, String planName, String planDuration) async {
    isLoading.value = true;

    try {
      // Create the payment intent using Stripe (Android)
      var paymentIntentData = await StripePaymentService.createPaymentIntent(amount, 'usd');
      if (paymentIntentData == null || paymentIntentData['client_secret'] == null) {
        throw Exception('Payment intent creation failed.');
      }

      // Initialize the payment sheet
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: paymentIntentData['client_secret'],
          merchantDisplayName: 'inloveandmercy',
          style: ThemeMode.system,
        ),
      );

      // Present the payment sheet to the user
      await Stripe.instance.presentPaymentSheet();

      // Save subscription data to Firestore after successful payment
      await saveSubscriptionToFirestore(planName, amount, planDuration);

      Get.snackbar(
        'Payment Successful (Android)',
        'Your subscription has been activated!',
        backgroundColor: Colors.green,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      print('Payment Error (Android): $e');
      Get.snackbar(
        'Payment Failed',
        'An error occurred during the payment process. Please try again.',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }
}
