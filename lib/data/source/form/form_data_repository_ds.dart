import 'package:dis_mobile/data/network/response/common_response.dart';
import 'package:dis_mobile/data/network/response/edit_pwd_data_response.dart';
import 'package:dis_mobile/data/network/response/form_data_response.dart';

import '../../network/response/get_pwd_verify_data_response.dart';

abstract class FormDataRepoDataStoreRemote {

  Future<FormDataResponse> saveOfficePWDData(Map<String, dynamic> map);

  Future<FormDataResponse> saveOnlinePWDData(Map<String, dynamic> map);

  Future<EditPwdDataResponse> getEditPwdRecords(Map<String, dynamic> requestBody);

  Future<EditPwdDataResponse> getPrintedEditPwdRecords(Map<String, dynamic> requestBody);

  Future<CommonDataResponse> editPwdRecord(String formId, Map<String, dynamic> requestBody);

  Future<GetPwdVerifyDataResponse> getPwdVerifyData(Map<String, dynamic> requestBody);

}

abstract class FormDataLocalDataStoreRemote {}
