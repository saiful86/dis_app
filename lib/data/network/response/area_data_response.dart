import 'package:dis_mobile/data/model/area_data.dart';
import 'package:dis_mobile/data/network/entity/district.dart';
import 'package:dis_mobile/data/network/entity/division.dart';
import 'package:dis_mobile/data/network/entity/form_entity.dart';
import 'package:dis_mobile/data/network/entity/mcu.dart';
import 'package:dis_mobile/data/network/entity/um.dart';
import 'package:dis_mobile/data/network/entity/ward.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:dis_mobile/domain/utils/base_tranformer.dart';
part 'area_data_response.g.dart';

/*
flutter pub run build_runner build --delete-conflicting-outputs
 */

@JsonSerializable()
class AreaDataResponse
    extends BaseTransformer<AreaDataResponse, AreaData> {

  @JsonKey(name: 'Status', defaultValue: 404, includeIfNull: false)
  int? status;

  @JsonKey(name: 'Message', defaultValue: "", includeIfNull: false)
  String? message;

  @JsonKey(name: 'Division')
  List<DivisionEntity>? divisions;

  @JsonKey(name: 'District')
  List<DistrictEntity>? districts;

  @JsonKey(name: 'MCU')
  List<MCUEntity>? mCUs;

  @JsonKey(name: 'UM')
  List<UMEntity>? uMs;

  @JsonKey(name: 'Ward')
  List<WardEntity>? wards;

  @JsonKey(name: 'FormEntity')
  List<FormDefaultEntity>? formEntities;

  AreaDataResponse({this.status=0, this.message="", this.divisions, this.districts,
      this.mCUs, this.uMs, this.wards, this.formEntities});

  factory AreaDataResponse.fromJson(Map<String, dynamic> json) =>
      _$AreaDataResponseFromJson(json);

  Map<String, dynamic> toJson() => _$AreaDataResponseToJson(this);

  @override
  AreaDataResponse restore(AreaData data) {
    return AreaDataResponse(
      divisions: data.divisions!.map((e) => DivisionEntity()).toList(),
      districts: data.districts!.map((e) => DistrictEntity()).toList(),
      mCUs: data.mcus!.map((e) => MCUEntity()).toList(),
      uMs: data.ums!.map((e) => UMEntity()).toList(),
      wards: data.wards!.map((e) => WardEntity()).toList(),
      formEntities: data.formEntities!.map((e) => FormDefaultEntity()).toList(),
    );
  }

  @override
  AreaData transform() {
    return AreaData(
      divisions: this.divisions!.map((e) => ItemData( itemCode:e.divisionCode,itemNameEng:e.divisionNameEng ,itemNameBng:e.divisionNameBng )).toList(),
      districts: this.districts!.map((e) => ItemData(itemCode: e.districtCode,itemNameEng:e.districtNameEng ,itemNameBng:e.districtNameBng )).toList(),
      mcus: this.mCUs!.map((e) => ItemData(itemCode: e.mCUCode,itemNameEng:e.mCUNameEng ,itemNameBng:e.mCUNameBng)).toList(),
      ums: this.uMs!.map((e) => ItemData(itemCode:e.uMCode ,itemNameEng:e.uMNameEng,itemNameBng:e.uMNameBng)).toList(),
      wards: this.wards!.map((e) => ItemData(itemCode:e.wardCode,itemNameEng:e.wardNameEng,itemNameBng:e.wardNameBng)).toList(),
      formEntities: this.formEntities!.map((e) => ItemData(itemCode:e.elementId,itemNameEng:e.elementTextEn ,itemNameBng:e.elementTextBn)).toList(),
    );

     /*
      divisions: this.divisions.map((e) => Division(divisionId:e.divisionId, divisionCode:e.divisionCode,divisionNameEng:e.divisionNameEng ,divisionNameBng:e.divisionNameBng )).toList(),
      districts: this.districts.map((e) => District(districtId:e.districtId, divisionCode: e.divisionCode, districtCode:e.districtCode,districtNameEng:e.districtNameEng ,districtNameBng:e.districtNameBng )).toList(),
      mcus: this.mCUs.map((e) => MCU(mCUId:e.mCUId,districtCode:e.districtCode,mCUCode: e.mCUCode,mCUNameEng:e.mCUNameEng ,mCUNameBng:e.mCUNameBng,mCUType:e.mCUType,uCDNameBng:e.uCDNameBng,uCDNameEng:e.uCDNameEng,isUCDMultiple:e.isUCDMultiple)).toList(),
      ums: this.uMs.map((e) => UM(uMId:e.uMId,districtCode:e.districtCode,mCUCode: e.mCUCode,uMCode:e.uMCode ,uMNameEng:e.uMNameEng,uMNameBng:e.uMNameBng,uCDNameBng:e.uCDNameBng,uCDNameEng:e.uCDNameEng,uMType:e.uMType,uCDNo: e.uCDNo)).toList(),
      wards: this.wards.map((e) => Ward(wardId:e.wardId,districtCode:e.districtCode,mCUCode: e.mCUCode,uMCode:e.uMCode ,wardCode:e.wardCode,wardNameEng:e.wardNameEng,wardNameBng:e.wardNameBng,uCDNameEng:e.uCDNameEng,cDNameBng:e.cDNameBng,uCDNo: e.uCDNo)).toList(),
      formEntities: this.formEntities.map((e) => FormEntity(pwdFormEntityId:e.pwdFormEntityId,elementId:e.elementId,elementOrder: e.elementOrder,elementTextEn:e.elementTextEn ,elementTextBn:e.elementTextBn,elementTable:e.elementTable,status:e.status)).toList(),
     */
  }
}
