import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dis_mobile/app/model/pwd_verify_data.dart';
import 'package:dis_mobile/app/model/pwd_verify_data_by_nid.dart';
import 'package:dis_mobile/data/model/edit_pwd_record_data.dart';
import 'package:dis_mobile/data/source/form/remote/form_data_remote_repository_ds.dart';
import 'package:dis_mobile/domain/model/common_response.dart';
import 'package:dis_mobile/domain/repository/form/form_data_respository.dart';
import 'package:dis_mobile/domain/utils/resource.dart';

import '../../model/office_contact_data.dart';

class FormDataRepositoryImpl extends FormDataRepository {

  final FormDataRemoteRepositoryDataSource _remoteRepositoryDataSource;

  FormDataRepositoryImpl(this._remoteRepositoryDataSource);

  @override
  Future<Resource<CommonResponse>> saveOfficePWDData(Map<String,dynamic> body) async {
    try {

      final response = await _remoteRepositoryDataSource.saveOfficePWDData(body);

      switch (response.status) {
        case 200:
          return Resource.success<CommonResponse>(data: response.transform());
        case 500:
        default:
          return Resource.error<CommonResponse>(error: response.message);
      }
    } on Exception catch (e) {
      print('Response 47 $e');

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
  Future<Resource<CommonResponse>> saveOnlinePWDData(Map<String,dynamic> body) async {
    try {

      final response = await _remoteRepositoryDataSource.saveOnlinePWDData(body);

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
  Future<Resource<CommonResponse>> editPwdForm(String formId, Map<String, dynamic> requestBody) async {
    try {

      final response = await _remoteRepositoryDataSource.editPwdRecord(formId, requestBody);

      print('Response  ${response.toJson()}');

      switch (response.status) {
        case 200:
          return Resource.success<CommonResponse>(data: response.transform());
        case 500:
        default:
          return Resource.error<CommonResponse>(error: response.message);
      }
    } on Exception catch (e) {
      print(e);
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
  Future<Resource<EditPwdRecord>> getEditPwdRecords(Map<String, dynamic> requestBody) async {
    try {

      final response = await _remoteRepositoryDataSource.getEditPwdRecords(requestBody);

      switch (response.status) {
        case 200:
          return Resource.success<EditPwdRecord>(data: response.transform());
        case 500:
        default:
          return Resource.error<EditPwdRecord>(error: response.message);
      }
    } on Exception catch (e) {
      if (e is HttpException) {
        return Resource.error<EditPwdRecord>(
            error: "Network Error", code: StatusCode.NETWORK_ERROR);
      } else {
        return Resource.error<EditPwdRecord>(
            error: "General Error", code: StatusCode.GENERAL_ERROR);
      }
    }
  }

  @override
  Future<Resource<EditPwdRecord>> getPrintedEditPwdRecords(Map<String, dynamic> requestBody)async{
    try {


      final response = await _remoteRepositoryDataSource.getPrintedEditPwdRecords(requestBody);

      print('Response  ${response.toJson()}');

      switch (response.status) {
        case 200:
          return Resource.success<EditPwdRecord>(data: response.transform());
        case 500:
        default:
          return Resource.error<EditPwdRecord>(error: response.message);
      }
    } on Exception catch (e) {
      if (e is HttpException) {
        return Resource.error<EditPwdRecord>(
            error: "Network Error", code: StatusCode.NETWORK_ERROR);
      } else {
        return Resource.error<EditPwdRecord>(
            error: "General Error", code: StatusCode.GENERAL_ERROR);
      }
    }
  }

  @override
  Future<Resource<PWDVerifyData>> getPwdVerifyInformation(Map<String, dynamic> requestBody) async{
    try {

      final response = await _remoteRepositoryDataSource.getPwdVerifyData(requestBody);

      print('Response  ${response.toJson()}');

      switch (response.status) {
        case 200:
          return Resource.success<PWDVerifyData>(data: response.transform());
        case 500:
        default:
          return Resource.error<PWDVerifyData>(error: response.message);
      }
    } on Exception catch (e) {
      if (e is HttpException) {
        return Resource.error<PWDVerifyData>(
            error: "Network Error", code: StatusCode.NETWORK_ERROR);
      } else {
        return Resource.error<PWDVerifyData>(
            error: "General Error", code: StatusCode.GENERAL_ERROR);
      }
    }
  }

  @override
  Future<Resource<PWDVerifyDataByNid>> getPwdVerifyInformationByNid(Map<String, dynamic> requestBody) async {
    try {
      print('Request  ${requestBody}');

      final response = await _remoteRepositoryDataSource.getPwdVerifyDataByNid(requestBody);

      print('Response 177  ${response.toJson()}');

      switch (response.status) {
        case 200:
          return Resource.success<PWDVerifyDataByNid>(data: response.transform());
        case 500:
          return Resource.error<PWDVerifyDataByNid>(error: response.SysMsg);
        default:
          return Resource.error<PWDVerifyDataByNid>(error: response.SysMsg);
      }
    } on DioException  catch (e) {

      if (e.response?.statusCode == 500) {
        //print('Server error3 : ${e.response?.data['SysMsg']}');
        // You can show a user-friendly message or handle the error as needed
        return Resource.error<PWDVerifyDataByNid>(error: e.response?.data['SysMsg'],code:500);
      }else{
        return Resource.error<PWDVerifyDataByNid>(
            error: "General Error ${e.toString()}", code: StatusCode.GENERAL_ERROR);
      }

      /*if (e is HttpException) {
        return Resource.error<PWDVerifyDataByNid>(
            error: "Network Error", code: StatusCode.NETWORK_ERROR);
      } else {
        print('Transformation Error: $e');
        return Resource.error<PWDVerifyDataByNid>(
            error: "General Error ${e.toString()}", code: StatusCode.GENERAL_ERROR);
      }*/
    }
  }

  @override
  Future<Resource<OfficeContactData>> getOfficeContactData(Map<String, dynamic> requestBody) async {
    try {
      print('Request  ${requestBody}');

      final response = await _remoteRepositoryDataSource.getOfficeAddress(requestBody);

      print('Response 177  ${response.toJson()}');

      switch (response.status) {
        case 200:
          return Resource.success<OfficeContactData>(data: response.transform());
        case 500:
          return Resource.error<OfficeContactData>(error: response.SysMsg);
        default:
          return Resource.error<OfficeContactData>(error: response.SysMsg);
      }
    } on DioException  catch (e) {

      if (e.response?.statusCode == 500) {
        //print('Server error3 : ${e.response?.data['SysMsg']}');
        // You can show a user-friendly message or handle the error as needed
        return Resource.error<OfficeContactData>(error: e.response?.data['SysMsg'],code:500);
      }else{
        return Resource.error<OfficeContactData>(
            error: "General Error ${e.toString()}", code: StatusCode.GENERAL_ERROR);
      }

      /*if (e is HttpException) {
        return Resource.error<PWDVerifyDataByNid>(
            error: "Network Error", code: StatusCode.NETWORK_ERROR);
      } else {
        print('Transformation Error: $e');
        return Resource.error<PWDVerifyDataByNid>(
            error: "General Error ${e.toString()}", code: StatusCode.GENERAL_ERROR);
      }*/
    }
  }

}
