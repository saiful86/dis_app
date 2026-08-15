import 'package:json_annotation/json_annotation.dart';

part 'app_update_data.g.dart';

@JsonSerializable()
class AppUpdateData{

  @JsonKey(name:'ReleaseName')
  String? versionName;

  @JsonKey(name:'ReleaseVersion')
  int? versionCode;

  @JsonKey(name:'IsSoftUpdate')
  bool? isSoftUpdate;


  AppUpdateData({this.versionName="", this.versionCode=0, this.isSoftUpdate=false});

  factory AppUpdateData.fromJson(Map<String, dynamic> json) =>
      _$AppUpdateDataFromJson(json);

  Map<String, dynamic> toJson() => _$AppUpdateDataToJson(this);

  @override
  String toString() {
    return 'AppUpdateData{versionName: $versionName, versionCode: $versionCode, isSoftUpdate: $isSoftUpdate}';
  }
}