
import 'package:json_annotation/json_annotation.dart';

part 'common_response.g.dart';

@JsonSerializable()
class CommonResponseEntity {

  @JsonKey(name:'FormId', defaultValue: '')
  String? formId;

  CommonResponseEntity({this.formId=""});

  factory CommonResponseEntity.fromJson(Map<String, dynamic> json) =>
      _$CommonResponseEntityFromJson(json);

  Map<String, dynamic> toJson() => _$CommonResponseEntityToJson(this);


}