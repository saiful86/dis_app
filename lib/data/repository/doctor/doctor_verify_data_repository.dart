import 'dart:io';
import 'package:dis_mobile/app/model/pwd_data.dart';
import 'package:dis_mobile/data/model/doctor.dart';
import 'package:dis_mobile/data/model/pwd_data_to_doctor_verify_data.dart';
import 'package:dis_mobile/data/source/doctor/remote/doctor_verify_remote_repository_ds.dart';
import 'package:dis_mobile/domain/model/common_response.dart';
import 'package:dis_mobile/domain/repository/doctor/doctor_verify_respository.dart';
import 'package:dis_mobile/domain/utils/resource.dart';

class DoctorVerifyRepositoryImpl extends DoctorVerifyRepository {

  final DoctorVerifyRemoteRepositoryDataSource _remoteRepositoryDataSource;

  DoctorVerifyRepositoryImpl(this._remoteRepositoryDataSource);

  @override
  Future<Resource<DoctorVerifyData>> getPwdDataToDoctorVerify(Map<String,dynamic> body) async {
    try {

      print('Response 34');

      final response = await _remoteRepositoryDataSource.getPwdDataToDoctorVerify(body);

      print('Response ${response.toJson()}');

      switch (response.status) {
        case 200:
          return Resource.success<DoctorVerifyData>(data: response.transform());

        case 500:
        default:
          return Resource.error<DoctorVerifyData>(error: response.message);
      }
    } on Exception catch (e) {
      print('Response 47 $e');

      if (e is HttpException) {
        return Resource.error<DoctorVerifyData>(
            error: "Network Error", code: StatusCode.NETWORK_ERROR);
      } else {
        return Resource.error<DoctorVerifyData>(
            error: "General Error", code: StatusCode.GENERAL_ERROR);
      }
    }
  }


  @override
  Future<Resource<CommonResponse>> saveDoctorVerificationPwdData(Map<String,dynamic> body, String formId) async {
    try {

      final response = await _remoteRepositoryDataSource.saveDoctorVerificationPwdData(body,formId);

      print('Response sfg ${response.toJson()}');

      switch (response.status) {
        case 200:
          return Resource.success<CommonResponse>(data: response.transform());

        case 500:
        default:
          return Resource.error<CommonResponse>(error: response.message);
      }
    } on Exception catch (e) {
      if (e is HttpException) {
        return Resource.error<CommonResponse>(
            error: "Network Error", code: StatusCode.NETWORK_ERROR);
      } else {
        return Resource.error<CommonResponse>(
            error: "General Error", code: StatusCode.GENERAL_ERROR);
      }
    }
  }

  @override
  Future<Resource<PwdData>> getPwdDataByFormId(Map<String, dynamic> requestBody) async {
    try {

      final response = await _remoteRepositoryDataSource.getPwdDataByFormId(requestBody);

      switch (response.status) {
        case 200:
          return Resource.success<PwdData>(data: response.transform());
        case 500:
        default:
          return Resource.error<PwdData>(error: response.message);
      }
    } on Exception catch (e) {

      print('ex $e');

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
  Future<Resource<DoctorInfo>> getDoctorInfo(Map<String, dynamic> requestBody) async {
    try {

      final response = await _remoteRepositoryDataSource.getDoctorInfo(requestBody);

      print('Response ${response.toJson()}');

      switch (response.status) {
        case 200:
          return Resource.success<DoctorInfo>(data: response.transform());
        case 500:
        default:
          return Resource.error<DoctorInfo>(error: response.message);
      }
    } on Exception catch (e) {

      print('ex $e');

      if (e is HttpException) {
        return Resource.error<DoctorInfo>(
            error: "Network Error", code: StatusCode.NETWORK_ERROR);
      } else {
        return Resource.error<DoctorInfo>(
            error: "General Error", code: StatusCode.GENERAL_ERROR);
      }
    }

  }
}
