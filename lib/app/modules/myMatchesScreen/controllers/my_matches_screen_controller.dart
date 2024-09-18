import 'package:get/get.dart';

class Match {
  final String name;
  final int age;
  final String height;
  final String city;
  final String state;
  final String country;

  Match({
    required this.name,
    required this.age,
    required this.height,
    required this.city,
    required this.state,
    required this.country,
  });
}

class MyMatchesScreenController extends GetxController {
  final List<Match> matches = [
    Match(
      name: 'Fatima Rahman',
      age: 24,
      height: '5\'2"',
      city: 'Islamabad',
      state: 'Islamabad Capital Territory',
      country: 'Pakistan',
    ),
    Match(
      name: 'Aisha Malik',
      age: 25,
      height: '5\'5"',
      city: 'Peshawar',
      state: 'Khyber Pakhtunkhwa',
      country: 'Pakistan',
    ),
    Match(
      name: 'Zainab Ahmed',
      age: 27,
      height: '5\'5"',
      city: 'Khyber Pakhtunkhwa',
      state: 'Khyber Pakhtunkhwa',
      country: 'Pakistan',
    ),
  ];
}
