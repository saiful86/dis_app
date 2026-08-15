import 'package:dis_mobile/data/network/api_service.dart';
import 'package:dis_mobile/data/network/response/common_response.dart';
import 'package:dis_mobile/data/network/response/doctor_info_response.dart';
import 'package:dis_mobile/data/network/response/pwd_data_response.dart';
import 'package:dis_mobile/data/network/response/pwd_data_to_doctor_verify_response.dart';
import 'package:dis_mobile/data/network/response/pwd_data_to_recommendation_response.dart';
import '../doctor_verify_repository_ds.dart';

class DoctorVerifyRemoteRepositoryDataSource extends DoctorVerifyRepoDataStoreRemote {

  final ApiService _apiService;

  DoctorVerifyRemoteRepositoryDataSource(this._apiService);

  @override
  Future<PwdDataToDoctorVerifyResponse> getPwdDataToDoctorVerify(Map<String, dynamic> requestBody) async {
    return _apiService.getPwdDataToDoctorVerify(requestBody);
  }

  @override
  Future<CommonDataResponse> saveDoctorVerificationPwdData(Map<String, dynamic> requestBody, String formId) async {
    return _apiService.saveDoctorVerificationPwdData(requestBody,formId);
  }

  @override
  Future<PWDDataResponse> getPwdDataByFormId(Map<String, dynamic> requestBody) async {
    return _apiService.getPwdDataByFormId(requestBody);
  }

  @override
  Future<DoctorInfoResponse> getDoctorInfo(Map<String, dynamic> requestBody) async {
    return _apiService.getDoctorInfo(requestBody);
  }
}