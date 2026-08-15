class VerifyOtpData {
  int? id;
  int? roleId;
  String? doctorNameEn;
  String? doctorNameBn;
  String? registrationNumEn;
  String? registrationNumBn;
  String? ucdNo;
  String? divisionCode;
  String? districtCode;
  String? mcuCode;
  String? ucdName;
  String? roleName;
  String? designation;
  String? workplace;
  String? mobile;
  String? photoData;
  String? signatureData;

  VerifyOtpData({
    required this.id,
    required this.roleId,
    required this.doctorNameEn,
    required this.doctorNameBn,
    required this.registrationNumEn,
    required this.registrationNumBn,
    required this.ucdNo,
    required this.divisionCode,
    required this.districtCode,
    required this.mcuCode,
    required this.ucdName,
    required this.roleName,
    required this.designation,
    required this.workplace,
    required this.mobile,
    required this.photoData,
    required this.signatureData,
  });

  @override
  String toString() {
    return 'VerifyOtpData{id: $id, roleId: $roleId, doctorNameEn: $doctorNameEn, doctorNameBn: $doctorNameBn, registrationNumEn: $registrationNumEn, registrationNumBn: $registrationNumBn, ucdNo: $ucdNo, divisionCode: $divisionCode, districtCode: $districtCode, mcuCode: $mcuCode, ucdName: $ucdName, roleName: $roleName, designation: $designation, workplace: $workplace, mobile: $mobile, photoData: $photoData, signatureData: $signatureData}';
  }
}







