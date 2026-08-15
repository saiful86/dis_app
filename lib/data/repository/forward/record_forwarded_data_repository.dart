import 'dart:io';
import 'package:dis_mobile/data/model/pwd_record_for_forwarded.dart';
import 'package:dis_mobile/data/source/forward/remote/record_foward_remote_repository_ds.dart';
import 'package:dis_mobile/domain/model/common_response.dart';
import 'package:dis_mobile/domain/repository/forward/record_forward_respository.dart';
import 'package:dis_mobile/domain/utils/resource.dart';

class RecordForwardedRepositoryImpl extends RecordForwardedRepository {

  final RecordForwardedRemoteRepositoryDataSource _remoteRepositoryDataSource;

  RecordForwardedRepositoryImpl(this._remoteRepositoryDataSource);

  @override
  Future<Resource<PwdRecordForForwarded>> getPwdForwardedRecord(Map<String, dynamic> requestBody) async{
    try {

      print('Response 34');

      final response = await _remoteRepositoryDataSource.getPwdForwardedRecord(requestBody);

      print('Response ${response.toJson()}');

      switch (response.status) {
        case 200:
          return Resource.success<PwdRecordForForwarded>(data: response.transform());

        case 500:
        default:
          return Resource.error<PwdRecordForForwarded>(error: response.message);
      }
    } on Exception catch (e) {
      print('Response 47 $e');

      if (e is HttpException) {
        return Resource.error<PwdRecordForForwarded>(
            error: "Network Error", code: StatusCode.NETWORK_ERROR);
      } else {
        return Resource.error<PwdRecordForForwarded>(
            error: "General Error", code: StatusCode.GENERAL_ERROR);
      }
    }
  }

  @override
  Future<Resource<CommonResponse>> savePwdForwardedRecord(Map<String, dynamic> requestBody) async {
    try {

      final response = await _remoteRepositoryDataSource.savePwdForwardedRecord(requestBody);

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
}
