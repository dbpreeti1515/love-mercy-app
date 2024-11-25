import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import '../../utils/AppImages.dart';

class Profile {
  final String name;
  final String countryOfResidence;
  final int age;
  final String height;
  final String heightUnit;
  final String userID;
  final String image;
  final String details;
  final String gender;
  final String occupation;

  Profile({
    required this.name,
    required this.countryOfResidence,
    required this.age,
    required this.height,
    required this.heightUnit,
    required this.userID,
    required this.image,
    required this.details,
    required this.gender,
    required this.occupation,
  });

  factory Profile.fromMap(Map<String, dynamic> data, String userId) {
    // Determine the profile image based on gender
    String profileImage = data['gender'] == 'Male'
        ? Appimages.maleBadge
        : Appimages.FemaleBadge;

    // Handle dateOfBirth field based on its type
    DateTime? birthDate;
    if (data['dateOfBirth'] is Timestamp) {
      birthDate = (data['dateOfBirth'] as Timestamp).toDate();
    } else if (data['dateOfBirth'] is String) {
      try {
        birthDate = DateFormat('MM/dd/yyyy').parse(data['dateOfBirth']);
      } catch (e) {
        print("Error parsing date: $e");
      }
    }

    return Profile(
      name: data['name'] ?? 'Unknown',
      countryOfResidence: data['countryOfResidence'] ?? 'N/A',
      age: birthDate != null ? calculateAge(birthDate) : 0,
      height: data['height'] ?? 'N/A',
      heightUnit: data['heightUnit'] ?? 'N/A',
      userID: userId,
      image: data['userAvtarUrl'] ??profileImage,
      gender: data['gender'] ??'',
      occupation: data['occupation'] ??'',
      details: "${data['height'] ?? 'N/A'} ${data['heightUnit'] ?? ''}, ${data['maritalStatus'] ?? 'Unknown'}, ${data['countryOfResidence'] ?? 'N/A'}",
    );
  }
}

// Helper function to calculate age
int calculateAge(DateTime birthDate) {
  DateTime today = DateTime.now();
  int age = today.year - birthDate.year;
  if (today.month < birthDate.month || (today.month == birthDate.month && today.day < birthDate.day)) {
    age--;
  }
  return age;
}
