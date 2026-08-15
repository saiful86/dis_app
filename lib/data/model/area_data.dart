
class AreaRequestData {

  final String? requestDataType;
  final bool hasParentCode;
  final String? divisionCode;
  final String? districtCode;
  final String? mCUType;
  final String? mCUCode;
  final String? uMCode;
  final String? wardCode;
  final String? formEntityId;

  AreaRequestData({
      this.requestDataType = "",
      this.hasParentCode = false,
      this.divisionCode = "",
      this.districtCode = "",
      this.mCUType = "",
      this.mCUCode = "",
      this.uMCode = "",
      this.wardCode = "",
      this.formEntityId = ""});

  @override
  String toString() {
    return 'AreaRequestData{requestDataType: $requestDataType, hasParentCode: $hasParentCode, divisionCode: $divisionCode, districtCode: $districtCode, mCUCode: $mCUCode, uMCode: $uMCode, wardCode: $wardCode, formEntityId: $formEntityId}';
  }
}

class AreaData {

  final List<ItemData>? divisions;
  final List<ItemData>? districts;
  final List<ItemData>? mcus;
  final List<ItemData>? ums;
  final List<ItemData>? wards;
  final List<ItemData>? formEntities;

  AreaData({this.divisions , this.districts, this.mcus, this.ums, this.wards,
      this.formEntities});
}

class ItemData /*extends Equatable*/ {

   String? itemCode;
   String? itemNameEng;
   String? itemNameBng;

  ItemData({this.itemCode = "",this.itemNameEng = "",this.itemNameBng = ""});

   @override
  String toString() {
    return 'ItemData{itemCode: $itemCode, itemNameEng: $itemNameEng, itemNameBng: $itemNameBng}';
  }

/*@override
  List<Object> get props => [itemCode,itemNameEng,itemNameBng];*/

/*  @override
  bool operator ==(Object other) => other is ItemData && other.itemCode == itemCode;

  @override
  int get hashCode => itemCode.hashCode;*/

}

class Division {
  final int? divisionId;
  final String? divisionCode;
  final String? divisionNameEng;
  final String? divisionNameBng;

  Division({this.divisionId= 0, this.divisionCode = "", this.divisionNameEng = "",
      this.divisionNameBng = ""});

  @override
  String toString() {
    return 'Division{divisionId: $divisionId, divisionCode: $divisionCode, divisionNameEng: $divisionNameEng, divisionNameBng: $divisionNameBng}';
  }
}

class District {

  final int? districtId;
  final String? divisionCode;
  final String? districtCode;
  final String? districtNameEng;
  final String? districtNameBng;

  District({this.districtId = 0, this.divisionCode = "", this.districtCode = "",
      this.districtNameEng = "", this.districtNameBng = ""});

  @override
  String toString() {
    return 'District{districtId: $districtId, divisionCode: $divisionCode, districtCode: $districtCode, districtNameEng: $districtNameEng, districtNameBng: $districtNameBng}';
  }
}

class MCU {
  final int? mCUId;
  final String? districtCode;
  final String? mCUCode;
  final String? mCUNameEng;
  final String? mCUNameBng;
  final String? mCUType;
  final String? uCDNameEng;
  final String? uCDNameBng;
  final String? isUCDMultiple;

  MCU({
      this.mCUId = 0,
      this.districtCode = "",
      this.mCUCode = "",
      this.mCUNameEng = "",
      this.mCUNameBng = "",
      this.mCUType = "",
      this.uCDNameEng = "",
      this.uCDNameBng = "",
      this.isUCDMultiple = ""});
}
class UM {

  final int? uMId;
  final String? districtCode;
  final String? mCUCode;
  final String? uMCode;
  final String? uMNameEng;
  final String? uMNameBng;
  final String? uMType;
  final String? uCDNo;
  final String? uCDNameEng;
  final String? uCDNameBng;

  UM({
      this.uMId = 0,
      this.districtCode = "",
      this.mCUCode = "",
      this.uMCode = "",
      this.uMNameEng = "",
      this.uMNameBng = "",
      this.uMType = "",
      this.uCDNo = "",
      this.uCDNameEng = "",
      this.uCDNameBng = ""});
}
class Ward {
  final int? wardId;
  final String? districtCode;
  final String? mCUCode;
  final String? uMCode;
  final String? wardCode;
  final String? wardNameEng;
  final String? wardNameBng;
  final String? uCDNo;
  final String? uCDNameEng;
  final String? cDNameBng;

  Ward({
      this.wardId = 0,
      this.districtCode = "",
      this.mCUCode = "",
      this.uMCode = "",
      this.wardCode = "",
      this.wardNameEng = "",
      this.wardNameBng = "",
      this.uCDNo = "",
      this.uCDNameEng = "",
      this.cDNameBng = ""});
}

class FormEntity {

  final int? pwdFormEntityId;
  final String? elementId;
  final String? elementOrder;
  final String? elementTextEn;
  final String? elementTextBn;
  final String? elementTable;
  final int? status;

  FormEntity({this.pwdFormEntityId = 0, this.elementId = "", this.elementOrder = "",
      this.elementTextEn = "", this.elementTextBn = "", this.elementTable = "", this.status = 0});
}







