import 'package:get/get.dart';

class VerifyYouridentityScreenController extends GetxController {
  //TODO: Implement VerifyYouridentityScreenController

  final count = 0.obs;
  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  var isIDUploaded = false.obs;
  var isSelfieUploaded = false.obs;

  // Method to handle uploading of government ID
  void uploadGovernmentID() {
    // Logic for uploading government ID
    // For this example, we'll simply toggle the upload status
    isIDUploaded.value = true;
  }

  // Method to handle taking a selfie
  void takeSelfie() {
    // Logic for taking and uploading a selfie
    // For this example, we'll simply toggle the upload status
    isSelfieUploaded.value = true;
  }
}
