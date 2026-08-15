import 'package:dis_mobile/domain/utils/base_tranformer.dart';
import 'package:dis_mobile/domain/model/common_response.dart';
import 'package:json_annotation/json_annotation.dart';

part 'common_response.g.dart';

@JsonSerializable()
class CommonDataResponse
    extends BaseTransformer<CommonDataResponse, CommonResponse> {

  @JsonKey(name: 'Status')
  int? status;

  @JsonKey(name: 'Message',)
  String? message;

  CommonDataResponse({this.status=0, this.message=""});

  factory CommonDataResponse.fromJson(Map<String, dynamic> json) =>
      _$CommonDataResponseFromJson(json);

  Map<String, dynamic> toJson() => _$CommonDataResponseToJson(this);

  @override
  CommonDataResponse restore(CommonResponse data) {
    return CommonDataResponse(
    );
  }

  @override
  CommonResponse transform() {
    return CommonResponse (
        status: (status==200)?true:false
    );
  }
}
