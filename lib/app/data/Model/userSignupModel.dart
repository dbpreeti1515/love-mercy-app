class UserModel {
  final String? uid;
  final String? name;
  final String? email;
  final String? contactNumber;
  final String? userType;
  final String? status;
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


  UserModel({
    this.uid,
    this.name,
    this.email,
    this.contactNumber,
    this.userType,
    this.status,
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
  });

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'contactNumber': contactNumber,
      'userType': userType,
      'status': status,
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
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'],
      name: map['name'],
      email: map['email'],
      contactNumber: map['contactNumber'],
      userType: map['userType'],
      status: map['status'],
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
    );
  }
}
