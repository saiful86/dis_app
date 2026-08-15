
import 'package:dis_mobile/data/network/entity/pwd_data_to_doctor_verify_entity.dart';
import 'package:dis_mobile/data/network/entity/pwd_data_to_edit_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'get_pwd_verify_data_by_nid.g.dart';

@JsonSerializable()
class GetPwdVerifyDataByNid {
  @JsonKey(name: 'name')
  String? name;

  @JsonKey(name: 'nameEn')
  String? nameEn;

  @JsonKey(name: 'mother')
  String? mother;

  @JsonKey(name: 'father')
  String? father;

  @JsonKey(name: 'spouse')
  String? spouse;

  @JsonKey(name: 'permanentAddress')
  Address? permanentAddress;

  @JsonKey(name: 'presentAddress')
  Address? presentAddress;


  GetPwdVerifyDataByNid({
    this.name,
    this.nameEn,
    this.mother,
    this.father,
    this.spouse,
    this.permanentAddress,
    this.presentAddress,
  });

  factory GetPwdVerifyDataByNid.fromJson(Map<String, dynamic> json) => _$GetPwdVerifyDataByNidFromJson(json);

  Map<String, dynamic> toJson() => _$GetPwdVerifyDataByNidToJson(this);
}

@JsonSerializable()
class Address {
  @JsonKey(name: 'division')
  String? division;

  @JsonKey(name: 'district')
  String? district;

  @JsonKey(name: 'rmo')
  String? rmo;

  @JsonKey(name: 'upozila')
  String? upozila;

  @JsonKey(name: 'unionOrWard')
  String? unionOrWard;

  @JsonKey(name: 'postOffice')
  String? postOffice;

  @JsonKey(name: 'postalCode')
  String? postalCode;

  @JsonKey(name: 'wardForUnionPorishod')
  String? wardForUnionPorishod;

  @JsonKey(name: 'additionalMouzaOrMoholla')
  String? additionalMouzaOrMoholla;

  @JsonKey(name: 'additionalVillageOrRoad')
  String? additionalVillageOrRoad;

  @JsonKey(name: 'homeOrHoldingNo')
  String? homeOrHoldingNo;

  @JsonKey(name: 'region')
  String? region;

  Address({
    this.division,
    this.district,
    this.rmo,
    this.upozila,
    this.unionOrWard,
    this.postOffice,
    this.postalCode,
    this.wardForUnionPorishod,
    this.additionalMouzaOrMoholla,
    this.additionalVillageOrRoad,
    this.homeOrHoldingNo,
    this.region,
  });

 // factory Address.fromJson(Map<String, dynamic> json) => _$AddressFromJson(json);
  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      additionalMouzaOrMoholla: json['additionalMouzaOrMoholla']?.toString(),
      additionalVillageOrRoad: json['additionalVillageOrRoad']?.toString(),
      district: json['district']?.toString(),
      division: json['division']?.toString(),
      homeOrHoldingNo: json['homeOrHoldingNo']?.toString(),
      postalCode: json['postalCode']?.toString(),
      postOffice: json['postOffice']?.toString(),
      region: json['region']?.toString(),
      rmo: json['rmo']?.toString(),
      upozila: json['upozila']?.toString(),
      wardForUnionPorishod: json['wardForUnionPorishod']?.toString(),
      unionOrWard: json['unionOrWard']?.toString(),
    );
  }
  Map<String, dynamic> toJson() => _$AddressToJson(this);
}
