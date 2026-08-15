import 'package:dis_mobile/data/model/edit_pwd_record_data.dart';
import 'package:dis_mobile/domain/model/common_response.dart';
import 'package:dis_mobile/domain/utils/resource.dart';

import '../../../app/model/pwd_verify_data.dart';
import '../../../app/model/pwd_verify_data_by_nid.dart';
import '../../../data/model/office_contact_data.dart';

abstract class FormDataRepository {

  Future<Resource<CommonResponse>> saveOfficePWDData(Map<String, dynamic> requestBody);

  Future<Resource<CommonResponse>> saveOnlinePWDData(Map<String, dynamic> requestBody);

  Future<Resource<EditPwdRecord>> getEditPwdRecords(Map<String, dynamic> requestBody);

  Future<Resource<EditPwdRecord>> getPrintedEditPwdRecords(Map<String, dynamic> requestBody);

  Future<Resource<CommonResponse>> editPwdForm(String formId, Map<String, dynamic> requestBody);

  Future<Resource<PWDVerifyData>> getPwdVerifyInformation(Map<String, dynamic> requestBody);
  Future<Resource<PWDVerifyDataByNid>> getPwdVerifyInformationByNid(Map<String, dynamic> requestBody);
  Future<Resource<OfficeContactData>> getOfficeContactData(Map<String, dynamic> requestBody);


}
