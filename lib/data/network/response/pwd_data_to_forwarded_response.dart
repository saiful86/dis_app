import 'package:dis_mobile/app/model/doctor_verify_record_item.dart';
import 'package:dis_mobile/app/model/pwd_record_item.dart';
import 'package:dis_mobile/data/model/pwd_data_to_doctor_verify_data.dart';
import 'package:dis_mobile/data/model/pwd_record_for_forwarded.dart';
import 'package:dis_mobile/data/model/pwd_record_for_recommendation.dart';
import 'package:dis_mobile/data/network/entity/pwd_data_to_doctor_verify_data.dart';
import 'package:dis_mobile/data/network/entity/pwd_record_for_approval_data.dart';
import 'package:dis_mobile/data/network/entity/pwd_record_for_forwarded.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:dis_mobile/domain/utils/base_tranformer.dart';

part 'pwd_data_to_forwarded_response.g.dart';

/*
flutter pub run build_runner build --delete-conflicting-outputs
 */

@JsonSerializable()
class PwdDataForForwardedResponse
    extends BaseTransformer<PwdDataForForwardedResponse, PwdRecordForForwarded> {

  @JsonKey(name: 'Status', defaultValue: 404, includeIfNull: false)
  int? status;

  @JsonKey(name: 'Message', defaultValue: "", includeIfNull: false)
  String? message;

  @JsonKey(name: 'Content')
  PwdRecordForForwardedData? content;

  PwdDataForForwardedResponse({this.status=0, this.message="",
      this.content}); //SignInResponse({this.provinces, this.error: false, this.message: ""});

  factory PwdDataForForwardedResponse.fromJson(Map<String, dynamic> json) =>
      _$PwdDataForForwardedResponseFromJson(json);

  Map<String, dynamic> toJson() => _$PwdDataForForwardedResponseToJson(this);

  @override
  PwdDataForForwardedResponse restore(PwdRecordForForwarded data) {
    return PwdDataForForwardedResponse(
        content: PwdRecordForForwardedData());
  }

  @override
  PwdRecordForForwarded transform() {
    return PwdRecordForForwarded(
       recordsTotal: content?.recordsTotal??0,
       item: content!.dataList!.map((e) => PwdRecordItem(formID: e.formId,nameBng: e.nameBangla,nameEng: e.nameEnglish,fatherName: e.fatherName,motherName:e.motherName)).toList()
      );
  }
}
