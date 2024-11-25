import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class AllImamScreenController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  var isLoading = true.obs;
  var imamsList = <Map<String, dynamic>>[].obs; // Observable list to store imam data

  @override
  void onInit() {
    super.onInit();
    fetchAllImam(); // Fetch data on initialization
  }

  Future<void> fetchAllImam() async {
    isLoading.value = true;
    try {
      final querySnapshot = await _firestore.collection('imams').get();

      // Clear the list before adding new data
      imamsList.clear();

      // Loop through each document and add data to the list
      for (var doc in querySnapshot.docs) {
        imamsList.add(doc.data()); // Add each document data as a Map to the list
        print(doc.data()); // Print each imam's data to the console
      }
    } catch (e) {
      print("Error fetching imams data: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
