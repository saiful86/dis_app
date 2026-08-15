import 'package:dis_mobile/data/network/api_service.dart';
import 'package:dis_mobile/data/network/response/common_response.dart';
import 'package:dis_mobile/data/network/response/edit_pwd_data_response.dart';
import 'package:dis_mobile/data/network/response/form_data_response.dart';
import 'package:dis_mobile/data/network/response/get_pwd_verify_data_by_nid_response.dart';
import 'package:dis_mobile/data/network/response/get_pwd_verify_data_response.dart';
import '../../../network/response/get_office_address_response.dart';
import '../form_data_repository_ds.dart';


class FormDataRemoteRepositoryDataSource extends FormDataRepoDataStoreRemote {

  final ApiService _apiService;

  FormDataRemoteRepositoryDataSource(this._apiService);

  @override
  Future<FormDataResponse> saveOfficePWDData(Map<String, dynamic> requestBody) async {

    return _apiService.saveOfficePWDData(requestBody);
  }

  @override
  Future<FormDataResponse> saveOnlinePWDData(Map<String, dynamic> requestBody) async {
    return _apiService.saveOnlinePWDData(requestBody);
  }

  @override
  Future<CommonDataResponse> editPwdRecord(String formId, Map<String, dynamic> requestBody) async {

    return _apiService.editPwdForm(formId, requestBody);
  }

  @override
  Future<EditPwdDataResponse> getEditPwdRecords(Map<String, dynamic> requestBody) async {

    return _apiService.getEditPwdRecords(requestBody);
  }

  @override
  Future<EditPwdDataResponse> getPrintedEditPwdRecords(Map<String, dynamic> requestBody) async {
    return _apiService.getPrintedEditPwdRecords(requestBody);
  }

  @override
  Future<GetPwdVerifyDataResponse> getPwdVerifyData(Map<String, dynamic> requestBody) async{
    return _apiService.getPwdVerifyInfo(requestBody);
  }

  @override
  Future<GetPwdVerifyDataByNidResponse> getPwdVerifyDataByNid(Map<String, dynamic> requestBody) async{
    return _apiService.getPwdVerifyInfoByNid(requestBody);
  }

  @override
  Future<GetOfficeAddressApiResponse> getOfficeAddress(Map<String, dynamic> requestBody) async{
    return _apiService.getOfficeAddress(requestBody);
  }
}
