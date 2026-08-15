
class OfficeContactData {

  final String? office;
  final String? mobile;
  final String? email;
  final String? address;

  OfficeContactData({
      this.office = "",
      this.mobile = "",
      this.email = "",
      this.address = "",});

  @override
  String toString() {
    return 'OfficeContactData{office: $office,  mobile: $mobile, email: $email, address: $address}';
  }
}







