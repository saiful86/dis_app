import 'package:dis_mobile/data/model/dis_status.dart';
import 'package:dis_mobile/data/network/entity/dis_status.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:dis_mobile/domain/utils/base_tranformer.dart';
part 'dis_status_response.g.dart';

/*
flutter pub run build_runner build --delete-conflicting-outputs
 */

@JsonSerializable()
class DisStatusResponse
    extends BaseTransformer<DisStatusResponse, DisStatus> {

  @JsonKey(name: 'Status', defaultValue: 404, includeIfNull: false)
  int? status;

  @JsonKey(name: 'Message', defaultValue: "", includeIfNull: false)
  String? message;

  @JsonKey(name: 'Content')
  List<DisStatusEntity>? userEntities;

  DisStatusResponse({this.status=0, this.message="",this.userEntities
  }); //SignInResponse({this.provinces, this.error: false, this.message: ""});

  factory DisStatusResponse.fromJson(Map<String, dynamic> json) =>
      _$DisStatusResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DisStatusResponseToJson(this);

  @override
  DisStatusResponse restore(DisStatus data) {
    return DisStatusResponse(userEntities: []);
  }

  @override
  DisStatus transform() {

    DisStatus disStatus = DisStatus();
    disStatus.userEntities = userEntities!;

    for(DisStatusEntity item in userEntities!){
      if(item.gender=="(১) পুরুষ"){
        disStatus.male = item.totalNo;
      }else if(item.gender=="(২) মহিলা"){
        disStatus.female = item.totalNo;
      }else if(item.gender=="(৩) হিজড়া"){
        disStatus.thirdGender = item.totalNo;
      }else if(item.gender=="Total"){
        disStatus.total = item.totalNo;
      }else{}
      /*if(item.gender=="(1) Male"){
        disStatus.male = item.totalNo;
      }else if(item.gender=="(2) Female"){
        disStatus.female = item.totalNo;
      }else if(item.gender=="(3) Third Gender"){
        disStatus.thirdGender = item.totalNo;
      }else{}*/
    }

    return disStatus;
  }
}
