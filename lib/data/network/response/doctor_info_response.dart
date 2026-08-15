import 'package:dis_mobile/data/model/doctor.dart';
import 'package:dis_mobile/data/network/entity/doctor_info_data.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:dis_mobile/domain/utils/base_tranformer.dart';
part 'doctor_info_response.g.dart';

/*
flutter pub run build_runner build --delete-conflicting-outputs
 */

@JsonSerializable()
class DoctorInfoResponse
    extends BaseTransformer<DoctorInfoResponse, DoctorInfo> {

  @JsonKey(name: 'Status', defaultValue: 404, includeIfNull: false)
  int? status;

  @JsonKey(name: 'Message', defaultValue: "", includeIfNull: false)
  String? message;

  @JsonKey(name: 'Content')
  DoctorInfoData? doctorEntity;

  DoctorInfoResponse({this.status=0, this.message="",this.doctorEntity});

  factory DoctorInfoResponse.fromJson(Map<String, dynamic> json) =>
      _$DoctorInfoResponseFromJson(json);

  Map<String, dynamic> toJson() => _$DoctorInfoResponseToJson(this);

  @override
  DoctorInfoResponse restore(DoctorInfo data) {
    return DoctorInfoResponse();
  }

  @override
  DoctorInfo transform() {

    return DoctorInfo(
      registrationCodeEn: doctorEntity?.registrationCodeEn??"",
      registrationCodeBn: doctorEntity?.registrationCodeBn??"",
      doctorNameEn: doctorEntity?.doctorNameEn??"",
      doctorNameBn: doctorEntity?.doctorNameBn??"",
    );

  }
}
