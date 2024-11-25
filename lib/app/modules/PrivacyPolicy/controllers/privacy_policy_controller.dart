import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class PrivacyPolicyController extends GetxController {
  var isLoading = true.obs; // To track loading state
  var privacyPolicy = ''.obs; // To store privacy policy content

  @override
  void onInit() {
    super.onInit();
    fetchPrivacyPolicy();
  }

  Future<void> fetchPrivacyPolicy() async {
    try {
      var response = await http.get(
        Uri.parse('https://app.termly.io/policy-viewer/policy.html?policyUUID=7f07f8d0-a8fc-40a1-890b-f7c656f55315#infouse'),
        headers: {'Content-Type': 'application/x-www-form-urlencoded'},
      );

      // Check the status of the response
      if (response.statusCode == 200) {
        // The policy content is in HTML format
        String policyContent = response.body; // This is HTML content
        privacyPolicy.value = policyContent;
      } else {
        privacyPolicy.value = 'Failed to load privacy policy';
      }
    } catch (e) {
      privacyPolicy.value = 'An error occurred: $e';
    } finally {
      isLoading.value = false; // Stop the loading indicator
    }
  }
}
