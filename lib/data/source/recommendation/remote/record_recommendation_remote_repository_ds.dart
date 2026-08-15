import 'package:dis_mobile/data/network/api_service.dart';
import 'package:dis_mobile/data/network/response/common_response.dart';
import 'package:dis_mobile/data/network/response/pwd_data_to_recommendation_response.dart';
import '../record_recommendation_repository_ds.dart';

class RecordRecommendationRemoteRepositoryDataSource extends RecordRecommendationRepoDataStoreRemote {

  final ApiService _apiService;

  RecordRecommendationRemoteRepositoryDataSource(this._apiService);

  @override
  Future<PwdDataForRecommendationResponse> getPwdRecommendationRecord(Map<String, dynamic> requestBody) async {
    return _apiService.getPwdDataForRecommendation(requestBody);
  }

  @override
  Future<CommonDataResponse> savePwdRecommendationRecord(Map<String, dynamic> requestBody) async {
    return _apiService.saveOfficeApprovePwdData(requestBody);
  }

}
