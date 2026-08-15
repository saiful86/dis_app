
import 'package:dis_mobile/data/network/response/common_response.dart';
import 'package:dis_mobile/data/network/response/pwd_data_to_forwarded_response.dart';
import 'package:dis_mobile/data/network/response/pwd_data_to_recommendation_response.dart';

abstract class RecordForwardedRepoDataStoreRemote {

  Future<PwdDataForForwardedResponse> getPwdForwardedRecord(Map<String,dynamic> requestBody);

  Future<CommonDataResponse> savePwdForwardedRecord(Map<String,dynamic> requestBody);

  //Future<PWDDataResponse> getPwdDataByFormId(Map<String,dynamic> requestBody);

}

abstract class RecordForwardedLocalDataStoreRemote {}
