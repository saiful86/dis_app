import 'dart:convert';
import 'package:dis_mobile/app/model/pwd_data.dart';
import 'package:dis_mobile/data/model/area_data.dart';
import 'package:dis_mobile/data/model/disability_data.dart';
import 'package:dis_mobile/data/model/office_contact_data.dart';
import 'package:dis_mobile/data/source/default/default_repository_ds.dart';
import 'package:flutter/services.dart';

class DefaultLocalRepositoryDataSource extends DefaultLocalDataStoreRemote {

  @override
  Future<List<ItemData>> getAreaData(AreaRequestData requestData) async {

    print( ' DefaultLocalRepository getAreaData  ${requestData.toString()}');

    List<ItemData> datas = [];

    if(requestData.requestDataType == 'Division') {

      String data = await rootBundle.loadString('assets/json/division_data.json');

      Map<String, dynamic> divisionData = json.decode(data);

      datas = (divisionData['Division'] as List)
          .map((e) => ItemData(itemCode: e['DivisionCode'] as String, itemNameEng: e['DivisionNameEng'] as String, itemNameBng: e['DivisionNameBng'] as String)).toList();

      print('DivisionCode ${datas.length}');

    }else if(requestData.requestDataType == 'District') {

      String data = await rootBundle.loadString('assets/json/district_data.json');

      Map<String, dynamic> districtData = json.decode(data);

      if(requestData.divisionCode!=null && requestData.divisionCode!.isNotEmpty) {
        datas = (districtData['District'] as List)
            .where((e) =>
        e['DivisionCode'] as String == requestData.divisionCode).toList()
            .map((e) => ItemData(itemCode: e['DistrictCode'] as String,
            itemNameEng: e['DistrictNameEng'] as String,
            itemNameBng: e['DistrictNameBng'] as String)).toList();
      }else{
        //All District
        datas = (districtData['District'] as List)
            .map((e) => ItemData(itemCode: e['DistrictCode'] as String,
            itemNameEng: e['DistrictNameEng'] as String,
            itemNameBng: e['DistrictNameBng'] as String)).toList();

      }
      print('District ${datas.length}');

    }else if(requestData.requestDataType == 'MCU') {

      print('MCU');

      String data = await rootBundle.loadString('assets/json/mcu_data.json');

      Map<String, dynamic> mcu = json.decode(data);

      datas = (mcu['MCU'] as List)
          .where((e) => e['DistrictCode'] as String == requestData.districtCode && e['MCUType'] as String == requestData.mCUType).toList()
          .map((e) => ItemData(itemCode: e['MCUCode'] as String, itemNameEng: e['MCUNameEng'] as String, itemNameBng: e['MCUNameBng'] as String)).toList();

    }else if(requestData.requestDataType == 'UM') {
      print('UM');

      String data = await rootBundle.loadString('assets/json/um_data.json');

      Map<String, dynamic> um = json.decode(data);

      datas = (um['UM'] as List)
          .where((e) => e['DistrictCode'] as String == requestData.districtCode && e['MCUCode'] as String == requestData.mCUCode ).toList()
          .map((e) => ItemData(itemCode: e['UMCode'] as String, itemNameEng: e['UMNameEng'] as String, itemNameBng: e['UMNameBng'] as String)).toList();

    }else if(requestData.requestDataType == 'Ward') {
      print('Ward');

      String data = await rootBundle.loadString('assets/json/ward_data.json');

      Map<String, dynamic> ward = json.decode(data);

      datas = (ward['Ward'] as List)
          .where((e) => e['DistrictCode'] as String == requestData.districtCode && e['MCUCode'] as String == requestData.mCUCode && e['UMCode'] as String == requestData.uMCode ).toList()
          .map((e) => ItemData(itemCode: e['WardCode'] as String, itemNameEng: e['WardNameEng'] as String, itemNameBng: e['WardNameBng'] as String)).toList();

      print('Ward ${datas.length}');

    } else if(requestData.requestDataType == 'Ethnicity') {
      print('Ethnicity');

      String data = await rootBundle.loadString('assets/json/form_entity_data.json');

      Map<String, dynamic> ward = json.decode(data);

      datas = (ward['FormEntity'] as List)
          .where((e) => e['ElementTable'] as String == 'ethnicity').toList()
          .map((e) => ItemData(itemCode: (e['ElementId'] as int).toString() , itemNameEng: e['ElementTextEn'] as String, itemNameBng: e['ElementTextBn'] as String)).toList();

      print('Ethnicity ${datas.length}');

    }

    return datas;

    /*data = await rootBundle.loadString('assets/json/district_data.json');
    Map<String, dynamic> districtData = json.decode(data);

    data = await rootBundle.loadString('assets/json/mcu_data.json');
    Map<String, dynamic> mcu_data = json.decode(data);

    data = await rootBundle.loadString('assets/json/um_data.json');
    Map<String, dynamic> um_data = json.decode(data);

    data = await rootBundle.loadString('assets/json/ward_data.json');
    Map<String, dynamic> ward_data = json.decode(data);

    data = await rootBundle.loadString('assets/json/form_entity_data.json');
    Map<String, dynamic> form_entity_data = json.decode(data);*/

    /*
    return AreaDataResponse(
      status: 200,
      message:'',
      divisions: (divisionData['Division'] as List)
          ?.map((e) => e == null
          ? null
          : DivisionEntity.fromJson(e as Map<String, dynamic>))
          ?.toList(),
      districts: (districtData['District'] as List)
          ?.map((e) => e == null
          ? null
          : DistrictEntity.fromJson(e as Map<String, dynamic>))
          ?.toList(),
      mCUs: (mcu_data['MCU'] as List)
          ?.map((e) =>
      e == null ? null : MCUEntity.fromJson(e as Map<String, dynamic>))
          ?.toList(),
      uMs: (um_data['UM'] as List)
          ?.map((e) =>
      e == null ? null : UMEntity.fromJson(e as Map<String, dynamic>))
          ?.toList(),
      wards: (*//*ward_data['Ward'] as*//* List())
          ?.map((e) =>
      e == null ? null : WardEntity.fromJson(e as Map<String, dynamic>))
          ?.toList(),
      formEntities: (*//*form_entity_data['FormEntity'] as*//* List())
          ?.map((e) => e == null
          ? null
          : FormDefaultEntity.fromJson(e as Map<String, dynamic>))
          ?.toList(),
    );
    */

  }

  @override
  Future<PwdData> transferAreaData(PwdData requestData) async {

    //Division
    try {
      String data = await rootBundle.loadString(
          'assets/json/division_data.json');
      Map<String, dynamic> jsonData = json.decode(data);
      var list_ = jsonData['Division'];
      List<Map<String, dynamic>> list = List<Map<String, dynamic>>.from(list_);
      for (final i in list) {
        if (i['DivisionCode'] == requestData.permAddrDivisionCode) {
          requestData.permAddrDivisionEng = i['DivisionNameEng'];
          requestData.permAddrDivisionBng = i['DivisionNameBng'];
          break;
        }
      }
      for (final i in list) {
        if (i['DivisionCode'] == requestData.presAddrDivisionCode) {
          requestData.presAddrDivisionEng = i['DivisionNameEng'];
          requestData.presAddrDivisionBng = i['DivisionNameBng'];
          break;
        }
      }

      //District and Birth Place
      data = await rootBundle.loadString('assets/json/district_data.json');
      jsonData = json.decode(data);
      list_ = jsonData['District'];
      list = List<Map<String, dynamic>>.from(list_);
      for (final i in list) {
        if (int.parse(i['DistrictCode']) == int.parse(
            requestData.permAddrDistrictCode != null &&
                requestData.permAddrDistrictCode!.isNotEmpty ? requestData
                .permAddrDistrictCode! : '0')) {
          requestData.permAddrDistrictEng = i['DistrictNameEng'];
          requestData.permAddrDistrictBng = i['DistrictNameBng'];
          break;
        }
      }
      for (final i in list) {
        if (int.parse(i['DistrictCode']) == int.parse(
            requestData.presAddrDistrictCode != null &&
                requestData.presAddrDistrictCode!.isNotEmpty ? requestData
                .presAddrDistrictCode! : '0')) {
          requestData.presAddrDistrictEng = i['DistrictNameEng'];
          requestData.presAddrDistrictBng = i['DistrictNameBng'];
          break;
        }
      }

      for (final i in list) {
        if (int.parse(i['DistrictCode']) == int.parse(
            requestData.birthplaceCode != null &&
                requestData.birthplaceCode!.isNotEmpty ? requestData
                .birthplaceCode! : '0')) {
          requestData.birthplaceEng = i['DistrictNameEng'];
          requestData.birthplaceBng = i['DistrictNameBng'];
          break;
        }
      }

      //MCU Type
      data = await rootBundle.loadString('assets/json/mcu_data.json');
      jsonData = json.decode(data);
      list_ = jsonData['MCU'];
      list = List<Map<String, dynamic>>.from(list_);
      for (final i in list) {
        if (i['MCUCode'] == requestData.permAddrCityMCUCode &&
            i['DistrictCode'] == requestData.permAddrDistrictCode) {
          requestData.permAddrCityMCUEng = i['MCUNameEng'];
          requestData.permAddrCityMCUBng = i['MCUNameBng'];
          break;
        }
      }
      for (final i in list) {
        if (i['MCUCode'] == requestData.presAddrCityMCUCode &&
            i['DistrictCode'] == requestData.presAddrDistrictCode) {
          requestData.presAddrCityMCUEng = i['MCUNameEng'];
          requestData.presAddrCityMCUBng = i['MCUNameBng'];
          break;
        }
      }

      //UM
      data = await rootBundle.loadString('assets/json/um_data.json');
      jsonData = json.decode(data);
      list_ = jsonData['UM'];
      list = List<Map<String, dynamic>>.from(list_);
      for (final i in list) {
        if (i['UMCode'] == requestData.permAddrUMCode &&
            i['MCUCode'] == requestData.permAddrCityMCUCode &&
            i['DistrictCode'] == requestData.permAddrDistrictCode) {
          requestData.permAddrUMEng = i['UMNameEng'];
          requestData.permAddrUMBng = i['UMNameBng'];
          break;
        }
      }
      for (final i in list) {
        if (i['UMCode'] == requestData.presAddrUMCode &&
            i['MCUCode'] == requestData.presAddrCityMCUCode &&
            i['DistrictCode'] == requestData.presAddrDistrictCode) {
          requestData.presAddrUMEng = i['UMNameEng'];
          requestData.presAddrUMBng = i['UMNameBng'];
          break;
        }
      }

      // Ward
      data = await rootBundle.loadString('assets/json/ward_data.json');
      jsonData = json.decode(data);
      list_ = jsonData['Ward'];
      list = List<Map<String, dynamic>>.from(list_);
      for (final i in list) {
        if (i['WardCode'] == requestData.permAddrCityWardCode) {
          requestData.permAddrCityWardEng = i['WardNameEng'];
          requestData.permAddrCityWardBng = i['WardNameBng'];
          break;
        }
      }
      for (final i in list) {
        if (i['WardCode'] == requestData.presAddrCityWardCode) {
          requestData.presAddrCityWardEng = i['WardNameEng'];
          requestData.presAddrCityWardBng = i['WardNameBng'];
          break;
        }
      }

      //Form Entity
      data = await rootBundle.loadString('assets/json/form_entity_data.json');
      jsonData = json.decode(data);
      list_ = jsonData['FormEntity'];
      list = List<Map<String, dynamic>>.from(list_);
      for (final i in list) {
        if (i['ElementTable'] == 'ethnicity' &&
            i['ElementId'] == int.parse(requestData?.ethnicityCode??'0')) {
          requestData.ethnicityEng = i['ElementTextEn'];
          requestData.ethnicityBng = i['ElementTextBn'];
          break;
        }
      }
    } on Exception catch (e) {
      print(' DefaultLocalRepositoryDataSource ${e}');
    }

    return requestData;

  }


  @override
  Future<List<ItemData>> getDisabilityData(DisabilityDataRequest requestData) async {

    print( ' DefaultLocalRepository getDisabilityData ${requestData.toString()}');

    List<ItemData> datas = [];

    if(requestData.requestDataType == 'DisabilityType') {
      print('DisabilityType');

      String data = await rootBundle.loadString('assets/json/form_entity_data.json');

      Map<String, dynamic> ward = json.decode(data);

      datas = (ward['FormEntity'] as List)
          .where((e) => e['ElementTable'] as String == 'disabilityType').toList()
          .map((e) => ItemData(itemCode: (e['PwdFormEntityId'] as int).toString() , itemNameEng: e['ElementTextEn'] as String, itemNameBng: e['ElementTextBn'] as String)).toList();

      print('Ethnicity ${datas.length}');

    }else if(requestData.requestDataType == 'DisabilityDegree') {
      print('DisabilityDegree');

      String data = await rootBundle.loadString('assets/json/form_entity_data.json');

      Map<String, dynamic> ward = json.decode(data);

      datas = (ward['FormEntity'] as List)
          .where((e) => e['ElementTable'] as String == 'degreeofDisability').toList()
          .map((e) => ItemData(itemCode: (e['PwdFormEntityId'] as int).toString() , itemNameEng: e['ElementTextEn'] as String, itemNameBng: e['ElementTextBn'] as String)).toList();

      print('Ethnicity ${datas.length}');

    }

    return datas;

  }

/*  @override
  Future<List<OfficeContactData>?> getOfficeContactData() async {
  try {
   // print(' officeContactDataUseCase get repo');

    List<OfficeContactData> datas = [];

    String data = await rootBundle.loadString('assets/json/office_contact.json');

    Map<String, dynamic> contactData = json.decode(data);

    //print(' officeContactDataUseCase ${contactData.length} ');

    datas = (contactData['data'] as List)
        .map((e) =>
        OfficeContactData(division: e['division'] as String,
            district: e['district'] as String,
            office: e['office'] as String,
            phone: e['phone'] as String,
            mobile: e['mobile'] as String,
            email: e['email'] as String,
            address: e['address'] as String
        )).toList();

    print('officeContactDataUseCase  ${datas.length}');
    return datas;
   }on Exception catch (e) {
    print('officeContactDataUseCase  ${e.toString()}');
    }

    return null;
  }*/

}
