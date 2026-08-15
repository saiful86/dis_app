
import 'package:dis_mobile/data/network/response/common_response.dart';
import 'package:dis_mobile/data/network/response/pwd_data_to_recommendation_response.dart';

abstract class RecordRecommendationRepoDataStoreRemote {

  Future<PwdDataForRecommendationResponse> getPwdRecommendationRecord(Map<String,dynamic> requestBody);

  Future<CommonDataResponse> savePwdRecommendationRecord(Map<String,dynamic> requestBody);

  //Future<PWDDataResponse> getPwdDataByFormId(Map<String,dynamic> requestBody);

}

abstract class DoctorVerifyLocalDataStoreRemote {}
