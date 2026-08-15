import 'package:dis_mobile/data/network/api_service.dart';
import 'package:dis_mobile/data/network/response/approved_pwd_data_response.dart';
import 'package:dis_mobile/data/network/response/common_response.dart';
import 'package:dis_mobile/data/network/response/pwd_data_to_recommendation_response.dart';
import '../approved_record_repository_ds.dart';

class ApprovedRecordRemoteRepositoryDataSource extends ApprovedRecordRepoDataStoreRemote {

  final ApiService _apiService;

  ApprovedRecordRemoteRepositoryDataSource(this._apiService);

  @override
  Future<ApprovedPwdDataResponse> getApprovedPwdData(Map<String, dynamic> requestBody) async{
    return _apiService.getApprovedPwdData(requestBody);
  }

}
