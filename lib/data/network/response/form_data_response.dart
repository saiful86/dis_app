import 'package:dis_mobile/domain/model/common_response.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:dis_mobile/domain/utils/base_tranformer.dart';
import 'package:dis_mobile/data/network/entity/common_response.dart';
part 'form_data_response.g.dart';

 /*
  flutter pub run build_runner build --delete-conflicting-outputs
 */

@JsonSerializable()
class FormDataResponse
    extends BaseTransformer<FormDataResponse, CommonResponse> {

  @JsonKey(name: 'Status', defaultValue: 404, includeIfNull: false)
  int? status;

  @JsonKey(name: 'Message', defaultValue: "", includeIfNull: false)
  String? message;

  @JsonKey(name: 'Content')
  CommonResponseEntity? commonResponseEntity;

  FormDataResponse({this.status=0, this.message="", this.commonResponseEntity});

  factory FormDataResponse.fromJson(Map<String, dynamic> json) =>
      _$FormDataResponseFromJson(json);

  Map<String, dynamic> toJson() => _$FormDataResponseToJson(this);

  @override
  FormDataResponse restore(CommonResponse data) {
    return FormDataResponse(
        commonResponseEntity: CommonResponseEntity());
  }

  @override
  CommonResponse transform() {
    return CommonResponse(
        status: status==200?true:false,
        formId:commonResponseEntity?.formId??""
      );
  }
}
