
import 'package:dis_mobile/data/network/entity/pwd_data_to_doctor_verify_entity.dart';
import 'package:dis_mobile/data/network/entity/pwd_data_to_edit_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'get_office_address.g.dart';

@JsonSerializable()
class GetOfficeAddress {
  @JsonKey(name: 'Address')
  String? Address;

  @JsonKey(name: 'Office')
  String? Office;

  @JsonKey(name: 'Mobile')
  String? Mobile;

  @JsonKey(name: 'Email')
  String? Email;



  GetOfficeAddress({
    this.Address,
    this.Office,
    this.Mobile,
    this.Email,
  });

  factory GetOfficeAddress.fromJson(Map<String, dynamic> json) => _$GetOfficeAddressFromJson(json);

  Map<String, dynamic> toJson() => _$GetOfficeAddressToJson(this);

  @override
  String toString() {
    return 'GetOfficeAddress{Address: $Address, Office: $Office, Mobile: $Mobile, Email: $Email}';
  }
}

