import 'package:dis_mobile/data/network/response/approved_pwd_data_response.dart';

abstract class ApprovedRecordRepoDataStoreRemote {

  Future<ApprovedPwdDataResponse> getApprovedPwdData(Map<String,dynamic> requestBody);

}

abstract class ApprovedRecordLocalDataStoreRemote {}
