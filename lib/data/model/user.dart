class User {
  bool isLoggedInUser = false;
  final String? userName;
  String? password;
  final int? id;
  final int? roleId;
  final String? optCode;
  final String? roleName;
  String? email;
  String? phone;
  String? name;
  final String? divisionCode;
  final String? divisionName;
  final String? districtCode;
  final String? districtName;
  final String? mcuCode;
  final String? mcuType;
  final String? mcuName;
  final String? umCode;
  final String? umName;
  final String? umType;
  final String? ucdNo;
  final String? ucdName;
  String? photo;
  String? token;
  String? address;
  String? website;
  String? signature;
  int? waitingForDoctorVerify = 0;
  int? waitingForApproved = 0;
  int? totalIdCards = 0;
  int? onlineApplications = 0;
  int? approvedRecords = 0;
  bool? rememberUser = false;
  bool? redirect = false;
  String? doctorNameEn;
  String? doctorNameBn;
  String? registrationNumEn;
  final String? registrationNumBn;
  String? designation;
  String? workplace;
  String? mobile;
  final String? photoData;
  final String? signatureData;
  final bool? hasListForVarification;

  User({
    this.name = "",
    this.userName = "",
    this.password = "",
    this.id = 0,
    this.optCode = "",
    this.roleId = 0,
    this.roleName = "",
    this.email = "",
    this.phone = "",
    this.divisionCode = "",
    this.divisionName = "",
    this.districtCode = "",
    this.districtName = "",
    this.mcuCode = "",
    this.mcuType = "",
    this.mcuName = "",
    this.umCode = "",
    this.umName = "",
    this.umType = "",
    this.ucdNo = "",
    this.ucdName = "",
    this.photo = "",
    this.token = "",
    this.address = "",
    this.website = "",
    this.signature = "",
    this.waitingForDoctorVerify = 0,
    this.waitingForApproved = 0,
    this.rememberUser = false,
    this.totalIdCards = 0,
    this.onlineApplications = 0,
    this.approvedRecords = 0,
    this.doctorNameEn,
    this.doctorNameBn,
    this.registrationNumEn,
    this.registrationNumBn,
    this.designation,
    this.workplace,
    this.mobile,
    this.photoData,
    this.signatureData,
    this.hasListForVarification = false
  });

  @override
  String toString() {
    return 'User{isLoggedInUser: $isLoggedInUser, userName: $userName, password: $password, id: $id, roleId: $roleId, optCode: $optCode, roleName: $roleName, email: $email, phone: $phone, name: $name, divisionCode: $divisionCode, divisionName: $divisionName, districtCode: $districtCode, districtName: $districtName, mcuCode: $mcuCode, mcuType: $mcuType, mcuName: $mcuName, umCode: $umCode, umName: $umName, umType: $umType, ucdNo: $ucdNo, ucdName: $ucdName, photo: $photo, token: $token, address: $address, website: $website, signature: $signature, waitingForDoctorVerify: $waitingForDoctorVerify, waitingForApproved: $waitingForApproved, totalIdCards: $totalIdCards, onlineApplications: $onlineApplications, approvedRecords: $approvedRecords, rememberUser: $rememberUser, redirect: $redirect, doctorNameEn: $doctorNameEn, doctorNameBn: $doctorNameBn, registrationNumEn: $registrationNumEn, registrationNumBn: $registrationNumBn, designation: $designation, workplace: $workplace, mobile: $mobile, photoData: $photoData, signatureData: $signatureData, hasListForVarification: $hasListForVarification}';
  }

}
