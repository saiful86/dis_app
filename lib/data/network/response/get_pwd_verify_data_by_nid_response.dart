import 'package:json_annotation/json_annotation.dart';
import 'package:dis_mobile/domain/utils/base_tranformer.dart';
import '../../../app/model/pwd_verify_data.dart';
import '../../../app/model/pwd_verify_data_by_nid.dart';
import '../entity/get_pwd_verify_data.dart';
import '../entity/get_pwd_verify_data_by_nid.dart';

part 'get_pwd_verify_data_by_nid_response.g.dart';

/*
flutter pub run build_runner build --delete-conflicting-outputs
 */

@JsonSerializable()
class GetPwdVerifyDataByNidResponse
    extends BaseTransformer<GetPwdVerifyDataByNidResponse, PWDVerifyDataByNid> {
  @JsonKey(name: 'Status', defaultValue: 404, includeIfNull: false)
  int? status;

  @JsonKey(name: 'Message', defaultValue: "", includeIfNull: false)
  String? message;

  @JsonKey(name: 'Content')
  GetPwdVerifyDataByNid? content;

  @JsonKey(name: 'SysMsg', defaultValue: "", includeIfNull: false)
  String? SysMsg;

  GetPwdVerifyDataByNidResponse(
      {this.status = 0,
      this.message = "",
      this.content,
      this.SysMsg}); //SignInResponse({this.provinces, this.error: false, this.message: ""});

  factory GetPwdVerifyDataByNidResponse.fromJson(Map<String, dynamic> json) =>
      _$GetPwdVerifyDataByNidResponseFromJson(json);

  Map<String, dynamic> toJson() => _$GetPwdVerifyDataByNidResponseToJson(this);

  @override
  GetPwdVerifyDataByNidResponse restore(PWDVerifyDataByNid data) {
    return GetPwdVerifyDataByNidResponse(content: GetPwdVerifyDataByNid());
  }

  @override
  PWDVerifyDataByNid transform() {
    return PWDVerifyDataByNid(
        father: content?.father ?? "",
        mother: content?.mother ?? "",
        name: content?.name ?? "",
        nameEn: content?.nameEn ?? "",
        spouse: content?.spouse ?? "",
        permanentAddress: AddressInfo(
          additionalMouzaOrMoholla: content?.permanentAddress?.additionalMouzaOrMoholla ?? "",
          additionalVillageOrRoad: content?.permanentAddress?.additionalVillageOrRoad ?? "",
          district: content?.permanentAddress?.district??"",
          division: content?.permanentAddress?.division??"",
            homeOrHoldingNo: content?.permanentAddress?.homeOrHoldingNo??"",
          postalCode: content?.permanentAddress?.postalCode??"",
          postOffice: content?.permanentAddress?.postOffice??"",
          region: content?.permanentAddress?.region??"",
          rmo: content?.permanentAddress?.rmo??"",
           upozila: content?.permanentAddress?.upozila??"",
          wardForUnionPorishod: content?.permanentAddress?.wardForUnionPorishod??"",


        ),
      presentAddress: AddressInfo( additionalMouzaOrMoholla: content?.presentAddress?.additionalMouzaOrMoholla ?? "",
        additionalVillageOrRoad: content?.presentAddress?.additionalVillageOrRoad ?? "",
        district: content?.presentAddress?.district??"",
        division: content?.presentAddress?.division??"",
        homeOrHoldingNo: content?.presentAddress?.homeOrHoldingNo??"",
        postalCode: content?.presentAddress?.postalCode??"",
        postOffice: content?.presentAddress?.postOffice??"",
        region: content?.presentAddress?.region??"",
        rmo: content?.presentAddress?.rmo??"",
        upozila: content?.presentAddress?.upozila??"",
        wardForUnionPorishod: content?.presentAddress?.wardForUnionPorishod??"",
      unionOrWard: content?.presentAddress?.unionOrWard??"")
    );
  }
}
