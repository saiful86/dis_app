class PWDVerifyDataByNid {

    String? name;
    String? nameEn;
    String? mother;
    String? father;
    String? spouse;
    AddressInfo? permanentAddress;
    AddressInfo? presentAddress;

    PWDVerifyDataByNid({this.name, this.nameEn, this.mother, this.father,
      this.spouse, this.permanentAddress, this.presentAddress});

    @override
  String toString() {
    return 'PWDVerifyDataByNid{name: $name, nameEn: $nameEn, mother: $mother, father: $father, spouse: $spouse, permanentAddress: $permanentAddress, presentAddress: $presentAddress, }';
  }
}

/*class PermanentAddress {

  String? division;
  String? district;
  String? rmo;
  String? upozila;
  String? postOffice;
  String? postalCode;
  String? wardForUnionPorishod;
  String? additionalMouzaOrMoholla;
  String? additionalVillageOrRoad;
  String? homeOrHoldingNo;
  String? region;

  PermanentAddress({  this.division,
    this.district,
    this.rmo,
    this.upozila,
    this.postOffice,
    this.postalCode,
    this.wardForUnionPorishod,
    this.additionalMouzaOrMoholla,
    this.additionalVillageOrRoad,
    this.homeOrHoldingNo,
    this.region}
    );
}*/
class AddressInfo {

  String? division;
  String? district;
  String? rmo;
  String? upozila;
  String? unionOrWard;
  String? postOffice;
  String? postalCode;
  String? wardForUnionPorishod;
  String? additionalMouzaOrMoholla;
  String? additionalVillageOrRoad;
  String? homeOrHoldingNo;
  String? region;

  AddressInfo({ this.division,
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
  this.region});

}