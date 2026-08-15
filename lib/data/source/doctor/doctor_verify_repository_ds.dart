import 'package:dis_mobile/data/network/response/common_response.dart';
import 'package:dis_mobile/data/network/response/doctor_info_response.dart';
import 'package:dis_mobile/data/network/response/pwd_data_response.dart';
import 'package:dis_mobile/data/network/response/pwd_data_to_doctor_verify_response.dart';

abstract class DoctorVerifyRepoDataStoreRemote {

  Future<PwdDataToDoctorVerifyResponse> getPwdDataToDoctorVerify(Map<String,dynamic> requestBody);

  Future<CommonDataResponse> saveDoctorVerificationPwdData(Map<String,dynamic> requestBody, String formId);

  Future<PWDDataResponse> getPwdDataByFormId(Map<String,dynamic> requestBody);

  Future<DoctorInfoResponse> getDoctorInfo( Map<String,dynamic> requestBody);

}

abstract class RecordRecommendationLocalDataStoreRemote {}
