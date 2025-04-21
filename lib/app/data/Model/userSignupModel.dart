import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String? uid;
  final String? name;
  final String? email;
  final String? contactNumber;
  final String? userType;
  final String? govt_Idstatus;
  final String? dateOfBirth;
  final String? gender;
  final String? maritalStatus;
  final String? countryOfResidence;
  final String? countryOfBirth;
  final String? citizenship;
  final String? education;
  final String? occupation;
  final String? eyeColor;
  final String? bodyType;
  final String? height;
  final String? heightUnit;
  final String? numberOfChildren;
  final String? religiousObservance;
  final bool? dailyPrayer;
  final bool? smokingStatus;
  final String? hobbies;
  final String? personalSummary;
  final String? partnerPreferences;
  final bool? isTermsAccepted;
  final bool? isWaliAgreementChecked;
  String? govtIdImageUrl;
  String? selfieUrl;
  final String? subscriptionPlan;
  final double? subscriptionPrice;
  final String? subscriptionDuration;
  final Timestamp? subscriptionBuyDate;
  final Timestamp? subscriptionExpiryDate;
  final String? subscriptionStatus;
  final int? subscriptionMaxProfileVisit;
  String? profileStatus;
  String? deviceToken;


  UserModel({
    this.uid,
    this.name,
    this.email,
    this.contactNumber,
    this.userType,
    this.govt_Idstatus,
    this.dateOfBirth,
    this.gender,
    this.maritalStatus,
    this.countryOfResidence,
    this.countryOfBirth,
    this.citizenship,
    this.education,
    this.occupation,
    this.eyeColor,
    this.bodyType,
    this.height,
    this.heightUnit,
    this.numberOfChildren,
    this.religiousObservance,
    this.dailyPrayer,
    this.smokingStatus,
    this.hobbies,
    this.personalSummary,
    this.partnerPreferences,
    this.isTermsAccepted,
    this.isWaliAgreementChecked,
    this.govtIdImageUrl,
    this.selfieUrl,
    this.deviceToken,
    //======Subcription==//
    this.subscriptionPlan,
    this.subscriptionPrice = 0.0,
    this.subscriptionDuration,
    this.subscriptionBuyDate,
    this.subscriptionExpiryDate,
    this.subscriptionStatus = 'inactive', // default status is 'inactive'
    this.subscriptionMaxProfileVisit = 10, // default value for max profile visit
    this.profileStatus

  });

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'contactNumber': contactNumber,
      'userType': userType,
      'status': govt_Idstatus,
      'dateOfBirth': dateOfBirth,
      'gender': gender,
      'maritalStatus': maritalStatus,
      'countryOfResidence': countryOfResidence,
      'countryOfBirth': countryOfBirth,
      'citizenship': citizenship,
      'education': education,
      'occupation': occupation,
      'eyeColor': eyeColor,
      'bodyType': bodyType,
      'height': height,
      'heightUnit': heightUnit,
      'numberOfChildren': numberOfChildren,
      'religiousObservance': religiousObservance,
      'dailyPrayer': dailyPrayer,
      'smokingStatus': smokingStatus,
      'hobbies': hobbies,
      'personalSummary': personalSummary,
      'partnerPreferences': partnerPreferences,
      'isTermsAccepted': isTermsAccepted,
      'isWaliAgreementChecked': isWaliAgreementChecked,
      'govtIdImageUrl': govtIdImageUrl,
      'selfieUrl': selfieUrl,
      'onesignal_player_id': deviceToken,

      //==========//
      'subscription_plan': subscriptionPlan,
      'subscription_price': subscriptionPrice,
      'subscription_duration': subscriptionDuration,
      'subscription_buy_date': subscriptionBuyDate,
      'subscription_expiry_date': subscriptionExpiryDate,
      'subscription_status': subscriptionStatus,
      'subscription_max_profile_visit': subscriptionMaxProfileVisit,
      'profileStatus': profileStatus
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'],
      name: map['name'],
      email: map['email'],
      contactNumber: map['contactNumber'],
      userType: map['userType'],
      govt_Idstatus: map['status'],
      dateOfBirth: map['dateOfBirth'],
      gender: map['gender'],
      maritalStatus: map['maritalStatus'],
      countryOfResidence: map['countryOfResidence'],
      countryOfBirth: map['countryOfBirth'],
      citizenship: map['citizenship'],
      education: map['education'],
      occupation: map['occupation'],
      eyeColor: map['eyeColor'],
      bodyType: map['bodyType'],
      height: map['height'],
      heightUnit: map['heightUnit'],
      numberOfChildren: map['numberOfChildren'],
      religiousObservance: map['religiousObservance'],
      dailyPrayer: map['dailyPrayer'],
      smokingStatus: map['smokingStatus'],
      hobbies: map['hobbies'],
      personalSummary: map['personalSummary'],
      partnerPreferences: map['partnerPreferences'],
      isTermsAccepted: map['isTermsAccepted'],
      isWaliAgreementChecked: map['isWaliAgreementChecked'],
      govtIdImageUrl: map['govtIdImageUrl'],
      selfieUrl: map['selfieUrl'],
      deviceToken: map['onesignal_player_id'],
      //======//
      subscriptionPlan: map['subscription_plan'],
      subscriptionPrice: map['subscription_price'] ?? 0.0,
      subscriptionDuration: map['subscription_duration'],
      subscriptionBuyDate: map['subscription_buy_date'],
      subscriptionExpiryDate: map['subscription_expiry_date'],
      subscriptionStatus: map['subscription_status'] ?? 'inactive',
      subscriptionMaxProfileVisit: map['subscription_max_profile_visit'] ?? 10,
      profileStatus: map['profileStatus']
    );
  }
}
