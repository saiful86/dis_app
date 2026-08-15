import 'package:json_annotation/json_annotation.dart';

part 'office_user_item_entity.g.dart';

@JsonSerializable()
class OfficeUserItemEntity {

  @JsonKey(name:'UserName')
  String? userName;

  @JsonKey(name:'SL')
  int? sL;

  @JsonKey(name:'MobileNumber')
  String? mobileNumber;

  @JsonKey(name:'Office')
  String? office;

  OfficeUserItemEntity({this.userName="", this.sL=0, this.mobileNumber="",this.office=""});

  factory OfficeUserItemEntity.fromJson(Map<String, dynamic> json) =>
      _$OfficeUserItemEntityFromJson(json);

  Map<String, dynamic> toJson() => _$OfficeUserItemEntityToJson(this);

}