import 'dart:io';
import 'package:dis_mobile/app/model/pwd_data.dart';
import 'package:dis_mobile/data/model/area_data.dart';
import 'package:dis_mobile/data/model/dis_status.dart';
import 'package:dis_mobile/data/model/disability_data.dart';
import 'package:dis_mobile/data/model/office_contact_data.dart';
import 'package:dis_mobile/data/source/default/default_repository_ds.dart';
import 'package:dis_mobile/data/source/default/local/default_local_repository_ds.dart';
import 'package:dis_mobile/domain/repository/default/default_respository.dart';
import 'package:dis_mobile/domain/utils/resource.dart';

class DefaultRepositoryImpl extends DefaultRepository {

  final DefaultRepoDataStoreRemote _remoteRepositoryDataSource;

  DefaultRepositoryImpl(this._remoteRepositoryDataSource);

  @override
  Future<Resource<DisStatus>> getDisStatusGenderWise() async {
    print("getDisStatusGenderWise");
    try {
      final response = await _remoteRepositoryDataSource.getDisStatusGenderWise();
      print('Response status ${response.toJson()}');
      switch (response.status) {
        case 200:
          return Resource.success<DisStatus>(data: response.transform());

        case 500:
        default:
          return Resource.error<DisStatus>(error: response.message);
      }
    } on Exception catch (e) {

      print('DefaultRepositoryImpl  Exception $e');

      if (e is HttpException) {
        return Resource.error<DisStatus>(
            error: "Network Error", code: StatusCode.NETWORK_ERROR);
      } else {
        return Resource.error<DisStatus>(
            error: "General Error", code: StatusCode.GENERAL_ERROR);
      }
    }
  }

  @override
  Future<Resource<List<ItemData>>> getAreaData(AreaRequestData requestData) async {
    print("DefaultRepositoryImpl");

    try {

     /* final response = await _remoteRepositoryDataSource.getAreaData();
      List<Division> decode(dynamic obj) {
        final decoded = jsonDecode(obj);
        return decoded.map<Division>((json) => DivisionEntity.fromJson(json)).toList();
      }
      final decoded = await compute(decode, response);
      print(" 60 Response  ${decoded.length}");*/

      var localRepository = DefaultLocalRepositoryDataSource();

      final response = await localRepository.getAreaData(requestData);

     // print('Response ${response.toJson()}');

      return Resource.success<List<ItemData>>(data: response);

     /* switch (response.status) {
        case 200:
          return Resource.success<List<ItemData>>(data: response.transform());

        case 500:
        default:
          return Resource.error<List<ItemData>>(error: response.message);
      }*/

    } on Exception catch (e) {

      print('DefaultRepositoryImpl  Exception $e');

      if (e is HttpException) {
        return Resource.error<List<ItemData>>(
            error: "Network Error", code: StatusCode.NETWORK_ERROR);
      } else {
        return Resource.error<List<ItemData>>(
            error: "General Error", code: StatusCode.GENERAL_ERROR);
      }
    }
  }

  @override
  Future<Resource<PwdData>> transferAreaData(PwdData pwdData) async {
    try {

      var localRepository = DefaultLocalRepositoryDataSource();

      final response = await localRepository.transferAreaData(pwdData);

      return Resource.success<PwdData>(data: response);


    } on Exception catch (e) {

      print('DefaultRepositoryImpl  Exception $e');

      if (e is HttpException) {
        return Resource.error<PwdData>(
            error: "Network Error", code: StatusCode.NETWORK_ERROR);
      } else {
        return Resource.error<PwdData>(
            error: "General Error", code: StatusCode.GENERAL_ERROR);
      }
    }
  }

  @override
  Future<Resource<List<ItemData>>> getDisabilityData(DisabilityDataRequest requestData) async {
    try {

      var localRepository = DefaultLocalRepositoryDataSource();

      final response = await localRepository.getDisabilityData(requestData);

      return Resource.success<List<ItemData>>(data: response);

    } on Exception catch (e) {

      print('DefaultRepositoryImpl  Exception $e');

      if (e is HttpException) {
        return Resource.error<List<ItemData>>(
            error: "Network Error", code: StatusCode.NETWORK_ERROR);
      } else {
        return Resource.error<List<ItemData>>(
            error: "General Error", code: StatusCode.GENERAL_ERROR);
      }
    }
  }

 /* @override
  Future<Resource<OfficeContactData>> getOfficeContactData() async {
    try {
      print(' officeContactDataUseCase get ');
      var localRepository = FormDataRemoteRepositoryDataSource();

      final response = await localRepository.getOfficeContactData();

       print('officeContactDataUseCase Response ${response}');

      return Resource.success<OfficeContactData>(data: response);

    } on Exception catch (e) {

      print('officeContactDataUseCase  Exception $e');

      if (e is HttpException) {
        return Resource.error<OfficeContactData>(
            error: "Network Error", code: StatusCode.NETWORK_ERROR);
      } else {
        return Resource.error<OfficeContactData>(
            error: "General Error", code: StatusCode.GENERAL_ERROR);
      }
    }
  }*/
}
