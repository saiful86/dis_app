import 'dart:io';
import 'package:dis_mobile/data/model/approved_pwd_record_data.dart';
import 'package:dis_mobile/data/source/approved/remote/approved_record_remote_repository_ds.dart';
import 'package:dis_mobile/domain/repository/approved/approved_record_respository.dart';
import 'package:dis_mobile/domain/utils/resource.dart';

class ApprovedRecordRepositoryImpl extends ApprovedRecordRepository {

  final ApprovedRecordRemoteRepositoryDataSource _remoteRepositoryDataSource;

  ApprovedRecordRepositoryImpl(this._remoteRepositoryDataSource);

  @override
  Future<Resource<ApprovedPwdRecord>> getApprovedPwdRecord(Map<String, dynamic> requestBody) async {
    try {

      print('Response 34');

      final response = await _remoteRepositoryDataSource.getApprovedPwdData(requestBody);

      print('Response ${response.toJson()}');

      switch (response.status) {
        case 200:
          return Resource.success<ApprovedPwdRecord>(data: response.transform());

        case 500:
        default:
          return Resource.error<ApprovedPwdRecord>(error: response.message);
      }
    } on Exception catch (e) {
      print('Response 47 $e');

      if (e is HttpException) {
        return Resource.error<ApprovedPwdRecord>(
            error: "Network Error", code: StatusCode.NETWORK_ERROR);
      } else {
        return Resource.error<ApprovedPwdRecord>(
            error: "General Error", code: StatusCode.GENERAL_ERROR);
      }
    }
  }
}
