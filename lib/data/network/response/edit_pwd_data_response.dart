
import 'package:dis_mobile/app/model/pwd_record_item.dart';
import 'package:dis_mobile/data/model/approved_pwd_record_data.dart';
import 'package:dis_mobile/data/model/edit_pwd_record_data.dart';
import 'package:dis_mobile/data/network/entity/approved_pwd_record_data.dart';
import 'package:dis_mobile/data/network/entity/edit_pwd_record_data.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:dis_mobile/domain/utils/base_tranformer.dart';

part 'edit_pwd_data_response.g.dart';

/*
flutter pub run build_runner build --delete-conflicting-outputs
 */

@JsonSerializable()
class EditPwdDataResponse
    extends BaseTransformer<EditPwdDataResponse, EditPwdRecord> {

  @JsonKey(name: 'Status', defaultValue: 404, includeIfNull: false)
  int? status;

  @JsonKey(name: 'Message', defaultValue: "", includeIfNull: false)
  String? message;

  @JsonKey(name: 'Content')
  EditPwdRecordData? content;

  EditPwdDataResponse({this.status=0, this.message="",
      this.content}); //SignInResponse({this.provinces, this.error: false, this.message: ""});

  factory EditPwdDataResponse.fromJson(Map<String, dynamic> json) =>
      _$EditPwdDataResponseFromJson(json);

  Map<String, dynamic> toJson() => _$EditPwdDataResponseToJson(this);

  @override
  EditPwdDataResponse restore(EditPwdRecord data) {
    return EditPwdDataResponse(
        content: EditPwdRecordData());
  }

  @override
  EditPwdRecord transform() {
    return EditPwdRecord(
        recordsTotal: content?.recordsTotal??0,
        items: content!.items!.map((e) => PwdRecordItem(formID: e.formId,nameBng: e.nameBangla,nameEng: e.nameEnglish,fatherName: e.fatherName,motherName:e.motherName)).toList()
      );
  }
}
