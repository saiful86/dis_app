import 'dart:io';
import 'package:dis_mobile/data/model/pwd_record_for_recommendation.dart';
import 'package:dis_mobile/data/source/recommendation/remote/record_recommendation_remote_repository_ds.dart';
import 'package:dis_mobile/domain/model/common_response.dart';
import 'package:dis_mobile/domain/repository/recommendation/record_recommendation_respository.dart';
import 'package:dis_mobile/domain/utils/resource.dart';

class RecordRecommendationRepositoryImpl extends RecordRecommendationRepository {

  final RecordRecommendationRemoteRepositoryDataSource _remoteRepositoryDataSource;

  RecordRecommendationRepositoryImpl(this._remoteRepositoryDataSource);

  @override
  Future<Resource<PwdRecordForRecommendation>> getPwdRecommendationRecord(Map<String, dynamic> requestBody) async{
    try {

      print('Response 34');

      final response = await _remoteRepositoryDataSource.getPwdRecommendationRecord(requestBody);

      print('Response ${response.toJson()}');

      switch (response.status) {
        case 200:
          return Resource.success<PwdRecordForRecommendation>(data: response.transform());

        case 500:
        default:
          return Resource.error<PwdRecordForRecommendation>(error: response.message);
      }
    } on Exception catch (e) {
      print('Response 47 $e');

      if (e is HttpException) {
        return Resource.error<PwdRecordForRecommendation>(
            error: "Network Error", code: StatusCode.NETWORK_ERROR);
      } else {
        return Resource.error<PwdRecordForRecommendation>(
            error: "General Error", code: StatusCode.GENERAL_ERROR);
      }
    }
  }

  @override
  Future<Resource<CommonResponse>> savePwdRecommendationRecord(Map<String, dynamic> requestBody) async {
    try {

      final response = await _remoteRepositoryDataSource.savePwdRecommendationRecord(requestBody);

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
