
import 'package:dis_mobile/app/model/pwd_record_item.dart';
import 'package:dis_mobile/data/model/approved_pwd_record_data.dart';
import 'package:dis_mobile/data/network/entity/approved_pwd_record_data.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:dis_mobile/domain/utils/base_tranformer.dart';

part 'approved_pwd_data_response.g.dart';

/*
flutter pub run build_runner build --delete-conflicting-outputs
 */

@JsonSerializable()
class ApprovedPwdDataResponse
    extends BaseTransformer<ApprovedPwdDataResponse, ApprovedPwdRecord> {

  @JsonKey(name: 'Status', defaultValue: 404, includeIfNull: false)
  int? status;

  @JsonKey(name: 'Message', defaultValue: "", includeIfNull: false)
  String? message;

  @JsonKey(name: 'Content')
  ApprovedPwdRecordData? content;

  ApprovedPwdDataResponse({this.status=0, this.message="",
      this.content}); //SignInResponse({this.provinces, this.error: false, this.message: ""});

  factory ApprovedPwdDataResponse.fromJson(Map<String, dynamic> json) =>
      _$ApprovedPwdDataResponseFromJson(json);

  Map<String, dynamic> toJson() => _$ApprovedPwdDataResponseToJson(this);

  @override
  ApprovedPwdDataResponse restore(ApprovedPwdRecord data) {
    return ApprovedPwdDataResponse(
        content: ApprovedPwdRecordData());
  }

  @override
  ApprovedPwdRecord transform() {
    return ApprovedPwdRecord(
       recordsTotal: content?.recordsTotal??0,
        items: content!.dataList!.map((e) => PwdRecordItem(formID: e.formId,nameBng: e.nameBangla,nameEng: e.nameEnglish,fatherName: e.fatherName,motherName:e.motherName)).toList()
      );
  }
}
