import 'package:json_annotation/json_annotation.dart';
part 'form_entity.g.dart';

@JsonSerializable()
class FormDefaultEntity {

  @JsonKey(name: "PwdFormEntityId")
  final int? pwdFormEntityId;

  @JsonKey(name: "ElementId")
  final String? elementId;

  @JsonKey(name: "ElementOrder")
  final String? elementOrder;

  @JsonKey(name: "ElementTextEn")
  final String? elementTextEn;

  @JsonKey(name: "ElementTextBn")
  final String? elementTextBn;

  @JsonKey(name: "ElementTable")
  final String? elementTable;

  @JsonKey(name: "Status")
  final int? status;


  FormDefaultEntity({this.pwdFormEntityId=0, this.elementId="", this.elementOrder="",
      this.elementTextEn="", this.elementTextBn="", this.elementTable="", this.status=0});

  factory FormDefaultEntity.fromJson(Map<String, dynamic> json) =>
      _$FormDefaultEntityFromJson(json);

  Map<String, dynamic> toJson() => _$FormDefaultEntityToJson(this);

}