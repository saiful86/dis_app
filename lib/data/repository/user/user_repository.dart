import 'dart:io';
import 'package:dis_mobile/data/model/office_user_list.dart';
import 'package:dis_mobile/data/model/user.dart';
import 'package:dis_mobile/data/source/user/remote/user_remote_repository_ds.dart';
import 'package:dis_mobile/domain/model/app_update_info.dart';
import 'package:dis_mobile/domain/model/common_response.dart';
import 'package:dis_mobile/domain/repository/user/user_respository.dart';
import 'package:dis_mobile/domain/utils/resource.dart';

import '../../model/generate_otp.dart';
import '../../network/response/generate_otp_response.dart';

class UserRepositoryImpl extends UserRepository {

  final UserRemoteRepositoryDataSource _remoteRepositoryDataSource;

  UserRepositoryImpl(this._remoteRepositoryDataSource);

  @override
  Future<Resource<User>> getLogin(Map<String,dynamic> map) async {
    print('UserRepositoryImpl  getLogin');
    try {
      final response = await _remoteRepositoryDataSource.getLogin(map);
      print('Response ${response.toJson()}');
      switch (response.status) {
        case 200:
          return Resource.success<User>(data: response.transform());

        case 500:
        default:
          return Resource.error<User>(error: response.message);
      }
    } on Exception catch (e) {

      print('UserRepositoryImpl  Exception $e');

      if (e is HttpException) {
        return Resource.error<User>(
            error: "Network Error", code: StatusCode.NETWORK_ERROR);
      } else {
        return Resource.error<User>(
            error: "General Error", code: StatusCode.GENERAL_ERROR);
      }
    }
  }

  @override
  Future<Resource<User>> getUserDashboardData(Map<String, dynamic> map) async {
    try {

      final response = await _remoteRepositoryDataSource.getUserDashboardData(map);

      switch (response.status) {
        case 200:
          return Resource.success<User>(data: response.transform());

        case 500:
        default:
          return Resource.error<User>(error: response.message);
      }
    } on Exception catch (e) {

      print('UserRepositoryImpl  Exception $e');

      if (e is HttpException) {
        return Resource.error<User>(
            error: "Network Error", code: StatusCode.NETWORK_ERROR);
      } else {
        return Resource.error<User>(
            error: "General Error", code: StatusCode.GENERAL_ERROR);
      }
    }
  }

  @override
  Future<Resource<User>> getUserProfileInfo(Map<String, dynamic> map) async {
    try {

      final response = await _remoteRepositoryDataSource.getUserProfileInfo(map);

      switch (response.status) {
        case 200:
          return Resource.success<User>(data: response.transform());

        case 500:
        default:
          return Resource.error<User>(error: response.message);
      }
    } on Exception catch (e) {

      print('UserRepositoryImpl  Exception $e');

      if (e is HttpException) {
        return Resource.error<User>(
            error: "Network Error", code: StatusCode.NETWORK_ERROR);
      } else {
        return Resource.error<User>(
            error: "General Error", code: StatusCode.GENERAL_ERROR);
      }
    }
  }

  @override
  Future<Resource<CommonResponse>> updateUserProfile(int userId, Map<String, dynamic> map) async{
    try {

      final response = await _remoteRepositoryDataSource.updateUserProfile(userId, map);

      switch (response.status) {
        case 200:
          return Resource.success<CommonResponse>(data: response.transform());

        case 500:
        default:
          return Resource.error<CommonResponse>(error: response.message);
      }
    } on Exception catch (e) {

      print('UserRepositoryImpl  Exception $e');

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
  Future<Resource<CommonResponse>> updateDoctorProfile(int userId, Map<String, dynamic> map) async{
    try {

      final response = await _remoteRepositoryDataSource.updateDoctorProfile(userId, map);

      switch (response.status) {
        case 200:
          return Resource.success<CommonResponse>(data: response.transform());

        case 500:
        default:
          return Resource.error<CommonResponse>(error: response.message);
      }
    } on Exception catch (e) {

      print('UserRepositoryImpl  Exception $e');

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
  Future<Resource<AppUpdateInfo>> getAppUpdateInfo() async {
    try {

      //print('UserRepositoryImpl getAppUpdateInfo');

      final response = await _remoteRepositoryDataSource.getAppUpdateInfo();

      switch (response.status) {
        case 200:
          return Resource.success<AppUpdateInfo>(data: response.transform());

        case 500:
        default:
          return Resource.error<AppUpdateInfo>(error: response.message);
      }
    } on Exception catch (e) {

      print('UserRepositoryImpl  Exception getAppUpdateInfo $e');

      if (e is HttpException) {
        return Resource.error<AppUpdateInfo>(
            error: "Network Error", code: StatusCode.NETWORK_ERROR);
      } else {
        return Resource.error<AppUpdateInfo>(
            error: "General Error", code: StatusCode.GENERAL_ERROR);
      }
    }
  }

  @override
  Future<Resource<OfficeUserList>> getOfficeUserList(Map<String, dynamic> map) async{
    try {

      final response = await _remoteRepositoryDataSource.getOfficeUserList(map);

      switch (response.status) {
        case 200:
          return Resource.success<OfficeUserList>(data: response.transform());

        case 500:
        default:
          return Resource.error<OfficeUserList>(error: response.message);
      }
    } on Exception catch (e) {

      print('UserRepositoryImpl  Exception $e');

      if (e is HttpException) {
        return Resource.error<OfficeUserList>(
            error: "Network Error", code: StatusCode.NETWORK_ERROR);
      } else {
        return Resource.error<OfficeUserList>(
            error: "General Error", code: StatusCode.GENERAL_ERROR);
      }
    }
  }

  @override
  Future<Resource<GenerateOtpData>> generateOtp(Map<String,dynamic> map) async {
    print('UserRepositoryImpl  getLogin');
    try {
      final response = await _remoteRepositoryDataSource.generateOtp(map);
      print('Response ${response.toJson()}');
      switch (response.status) {
        case 200:
          return Resource.success<GenerateOtpData>(data: response.transform());

        case 500:
        default:
          return Resource.error<GenerateOtpData>(error: response.message);
      }
    } on Exception catch (e) {

      print('UserRepositoryImpl  Exception $e');

      if (e is HttpException) {
        return Resource.error<GenerateOtpData>(
            error: "Network Error", code: StatusCode.NETWORK_ERROR);
      } else {
        return Resource.error<GenerateOtpData>(
            error: "General Error", code: StatusCode.GENERAL_ERROR);
      }
    }
  }

  @override
  Future<Resource<User>> verifyOtp(Map<String,dynamic> map) async {
    print('UserRepositoryImpl  getLogin');
    try {
      final response = await _remoteRepositoryDataSource.verifyOtp(map);
      print('Response ${response.toJson()}');
      switch (response.status) {
        case 200:
          return Resource.success<User>(data: response.transform());

        case 500:
        default:
          return Resource.error<User>(error: response.message);
      }
    } on Exception catch (e) {

      print('UserRepositoryImpl  Exception $e');

      if (e is HttpException) {
        return Resource.error<User>(
            error: "Network Error", code: StatusCode.NETWORK_ERROR);
      } else {
        return Resource.error<User>(
            error: "General Error", code: StatusCode.GENERAL_ERROR);
      }
    }
  }

  @override
  Future<Resource<User>> getDoctorProfileInfo(Map<String,dynamic> map) async {
    print('UserRepositoryImpl  getLogin $map');
    try {
      final response = await _remoteRepositoryDataSource.getDoctorProfileInfo(map);
      print('Response ${response.toJson()}');
      switch (response.status) {
        case 200:
          return Resource.success<User>(data: response.transform());

        case 500:
        default:
          return Resource.error<User>(error: response.message);
      }
    } on Exception catch (e) {

      print('UserRepositoryImpl  Exception $e');

      if (e is HttpException) {
        return Resource.error<User>(
            error: "Network Error", code: StatusCode.NETWORK_ERROR);
      } else {
        return Resource.error<User>(
            error: "General Error", code: StatusCode.GENERAL_ERROR);
      }
    }
  }
}
