import 'package:dis_mobile/data/network/api_service.dart';
import 'package:dis_mobile/data/network/response/common_response.dart';
import 'package:dis_mobile/data/network/response/pwd_data_to_forwarded_response.dart';
import 'package:dis_mobile/data/network/response/pwd_data_to_recommendation_response.dart';
import '../record_forwarded_repository_ds.dart';

class RecordForwardedRemoteRepositoryDataSource extends RecordForwardedRepoDataStoreRemote {

  final ApiService _apiService;

  RecordForwardedRemoteRepositoryDataSource(this._apiService);

  @override
  Future<PwdDataForForwardedResponse> getPwdForwardedRecord(Map<String, dynamic> requestBody) async {
    return _apiService.getPwdDataForForward(requestBody);
  }

  @override
  Future<CommonDataResponse> savePwdForwardedRecord(Map<String, dynamic> requestBody) async {
    return _apiService.savePwdDataForForward(requestBody);
  }

}
