import 'package:dis_mobile/app/model/doctor_verify_record_item.dart';
import 'package:dis_mobile/data/model/pwd_data_to_doctor_verify_data.dart';
import 'package:dis_mobile/data/network/entity/pwd_data_to_doctor_verify_data.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:dis_mobile/domain/utils/base_tranformer.dart';

part 'pwd_data_to_doctor_verify_response.g.dart';

/*
flutter pub run build_runner build --delete-conflicting-outputs
 */

@JsonSerializable()
class PwdDataToDoctorVerifyResponse
    extends BaseTransformer<PwdDataToDoctorVerifyResponse, DoctorVerifyData> {

  @JsonKey(name: 'Status', defaultValue: 404, includeIfNull: false)
  int? status;

  @JsonKey(name: 'Message', defaultValue: "", includeIfNull: false)
  String? message;

  @JsonKey(name: 'Content')
  PwdDataToDoctorVerifyData? content;

  PwdDataToDoctorVerifyResponse({this.status=0, this.message="",
      this.content}); //SignInResponse({this.provinces, this.error: false, this.message: ""});

  factory PwdDataToDoctorVerifyResponse.fromJson(Map<String, dynamic> json) =>
      _$PwdDataToDoctorVerifyResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PwdDataToDoctorVerifyResponseToJson(this);

  @override
  PwdDataToDoctorVerifyResponse restore(DoctorVerifyData data) {
    return PwdDataToDoctorVerifyResponse(
        content: PwdDataToDoctorVerifyData());
  }

  @override
  DoctorVerifyData transform() {
    return DoctorVerifyData(
       recordsTotal: content?.recordsTotal??0,
       item: content!.dataList!.map((e) => DoctorVerifyRecordItem(formID: e.formId,nameBng: e.nameBangla,nameEng: e.nameEnglish,fatherName: e.fatherName,motherName:e.motherName)).toList()
      );
  }
}
