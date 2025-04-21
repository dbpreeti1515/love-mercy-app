class ImamModel {
  String? uid;
  String? name;
  String? email;
  String? contactNumber;
  String?userType;
  String? gender;
  String? location;
  String? accreditation;
  String? languagesSpoken;
  String? specialtyService;
  int? yearsAsImam;
  bool offersPremaritalConsultations;
  bool offersWaliService;
  String? profilePictureUrl;
  String? status;
  String? profileStatus;
  String? deviceToken;

  ImamModel({
    this.uid,
    this.name,
    this.email,
    this.contactNumber,
    this.userType,
    this.gender,
    this.location,
    this.accreditation,
    this.languagesSpoken,
    this.specialtyService,
    this.yearsAsImam,
    this.offersPremaritalConsultations = false,
    this.offersWaliService = false,
    this.profilePictureUrl,
    this.status,
    this.profileStatus,
    this.deviceToken
  });

  // Converts from a Map to an ImamModel object
  factory ImamModel.fromMap(Map<String, dynamic> data) {
    return ImamModel(
      uid: data['uid'] ?? '',
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      contactNumber: data['contactNumber']??"",
      userType: data['usertype']??"",
      gender: data['gender'] ?? '',
      location: data['location'] ?? '',
      accreditation: data['accreditation'] ?? '',
      languagesSpoken: data['languagesSpoken'] ?? '',
      specialtyService: data['specialtyService'] ?? '',
      yearsAsImam: data['yearsAsImam'] ?? 0,
      offersPremaritalConsultations: data['offersPremaritalConsultations'] ?? false,
      offersWaliService: data['offersWaliService'] ?? false,
      profilePictureUrl: data['profilePictureUrl'] ?? '',
      status: data['status'] ?? '',
      profileStatus: data['profileStatus'] ?? '',
      deviceToken: data['onesignal_player_id']??""
    );
  }

  // Converts the ImamModel object to a Map
  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'email':email,
      'gender': gender,
      'location': location,
      'usertype':userType,
      'accreditation': accreditation,
      'languagesSpoken': languagesSpoken,
      'specialtyService': specialtyService,
      'yearsAsImam': yearsAsImam,
      'offersPremaritalConsultations': offersPremaritalConsultations,
      'offersWaliService': offersWaliService,
      'profilePictureUrl': profilePictureUrl,
      'status': status,
      'profileStatus': profileStatus,
      'onesignal_player_id':deviceToken,
    };
  }
}
