import 'package:dis_mobile/app/model/pwd_data.dart';
import 'package:dis_mobile/data/model/doctor.dart';
import 'package:dis_mobile/data/model/pwd_data_to_doctor_verify_data.dart';
import 'package:dis_mobile/domain/model/common_response.dart';
import 'package:dis_mobile/domain/utils/resource.dart';

abstract class DoctorVerifyRepository {

  Future<Resource<DoctorVerifyData>> getPwdDataToDoctorVerify(Map<String,dynamic> requestBody);

  Future<Resource<CommonResponse>> saveDoctorVerificationPwdData(Map<String,dynamic> requestBody, String formId);

  Future<Resource<PwdData>> getPwdDataByFormId(Map<String,dynamic> requestBody);

  Future<Resource<DoctorInfo>> getDoctorInfo(Map<String,dynamic> requestBody);

}
