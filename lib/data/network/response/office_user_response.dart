import 'package:dis_mobile/app/model/office_user_info.dart';
import 'package:dis_mobile/data/model/office_user_list.dart';
import 'package:dis_mobile/data/network/entity/office_user_entity.dart';
import 'package:dis_mobile/domain/utils/base_tranformer.dart';
import 'package:json_annotation/json_annotation.dart';

part 'office_user_response.g.dart';

@JsonSerializable()
class OfficeUserResponse
    extends BaseTransformer<OfficeUserResponse, OfficeUserList> {

  @JsonKey(name: 'Status')
  int? status;

  @JsonKey(name: 'Message',)
  String? message;

  @JsonKey(name: 'Content',)
  OfficeUserEntity? content;

  OfficeUserResponse({this.status=0, this.message="",this.content});

  factory OfficeUserResponse.fromJson(Map<String, dynamic> json) =>
      _$OfficeUserResponseFromJson(json);

  Map<String, dynamic> toJson() => _$OfficeUserResponseToJson(this);

  @override
  OfficeUserResponse restore(OfficeUserList data) {
    return OfficeUserResponse(
    );
  }

  @override
  OfficeUserList transform() {
   return OfficeUserList(
        recordsTotal: content?.recordsTotal??0,
        item: content!.officeUserList!.map((e) => OfficeUserInfo(userName: e.userName,sl: e.sL,mobileNumber: e.mobileNumber,office: e.office)).toList()
    );
  }
}
