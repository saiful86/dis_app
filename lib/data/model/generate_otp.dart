
class GenerateOtpData {

  final int? UserId;
  final String? OtpCode;

  GenerateOtpData({
      this.UserId = 0,
      this.OtpCode = '',});

  @override
  String toString() {
    return 'GenerateOtpData{UserId: $UserId, OtpCode: $OtpCode}';
  }
}






