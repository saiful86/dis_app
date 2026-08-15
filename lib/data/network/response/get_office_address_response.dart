import 'package:json_annotation/json_annotation.dart';
import 'package:dis_mobile/domain/utils/base_tranformer.dart';
import '../../../app/model/pwd_verify_data.dart';
import '../../../app/model/pwd_verify_data_by_nid.dart';
import '../../model/office_contact_data.dart';
import '../entity/get_office_address.dart';
import '../entity/get_pwd_verify_data.dart';
import '../entity/get_pwd_verify_data_by_nid.dart';

part 'get_office_address_response.g.dart';

/*
flutter pub run build_runner build --delete-conflicting-outputs
 */

@JsonSerializable()
class GetOfficeAddressApiResponse
    extends BaseTransformer<GetOfficeAddressApiResponse, OfficeContactData> {
  @JsonKey(name: 'Status', defaultValue: 404, includeIfNull: false)
  int? status;

  @JsonKey(name: 'Message', defaultValue: "", includeIfNull: false)
  String? message;

  @JsonKey(name: 'Content')
  GetOfficeAddress? content;

  @JsonKey(name: 'SysMsg', defaultValue: "", includeIfNull: false)
  String? SysMsg;

  GetOfficeAddressApiResponse(
      {this.status = 0,
      this.message = "",
      this.content,
      this.SysMsg}); //SignInResponse({this.provinces, this.error: false, this.message: ""});

  factory GetOfficeAddressApiResponse.fromJson(Map<String, dynamic> json) =>
      _$GetOfficeAddressApiResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GetOfficeAddressApiResponseToJson(this);

  @override
  GetOfficeAddressApiResponse restore(OfficeContactData data) {
    return GetOfficeAddressApiResponse(content: GetOfficeAddress());
  }

  @override
  OfficeContactData transform() {
    return OfficeContactData(
        address: content?.Address ?? "",
        email: content?.Email ?? "",
        mobile: content?.Mobile ?? "",
        office: content?.Office ?? "",
    );
  }
}
