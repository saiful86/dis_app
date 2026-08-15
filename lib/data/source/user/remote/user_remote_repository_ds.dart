import 'package:dis_mobile/data/network/api_service.dart';
import 'package:dis_mobile/data/network/response/app_update_info_response.dart';
import 'package:dis_mobile/data/network/response/common_response.dart';
import 'package:dis_mobile/data/network/response/office_user_response.dart';
import 'package:dis_mobile/data/network/response/signin_response.dart';
import 'package:dis_mobile/data/network/response/user_dashboard_response.dart';
import 'package:dis_mobile/data/network/response/user_profile_response.dart';
import '../../../network/response/doctor_profile_response.dart';
import '../../../network/response/generate_otp_response.dart';
import '../user_repository_ds.dart';

class UserRemoteRepositoryDataSource extends UserRepoDataStoreRemote {

  final ApiService _apiService;

  UserRemoteRepositoryDataSource(this._apiService);

  @override
  Future<SignInResponse> getLogin(Map<String,dynamic> reqBody) async {
    return _apiService.getLogin(reqBody);
  }

  @override
  Future<UserDashboardDataResponse> getUserDashboardData(Map<String, dynamic> reqBody) async {
    return _apiService.getOfficeUserDashboard(reqBody);
  }

  @override
  Future<UserProfileResponse> getUserProfileInfo(Map<String, dynamic> reqBody) async{
    return _apiService.getUserProfile(reqBody);
  }

  @override
  Future<CommonDataResponse> updateUserProfile(int userId, Map<String, dynamic> reqBody) async{
    return _apiService.updateUserProfile(userId, reqBody);
  }

  @override
  Future<CommonDataResponse> updateDoctorProfile(int userId, Map<String, dynamic> reqBody) async{
    return _apiService.updateDoctorProfile(userId, reqBody);
  }

  @override
  Future<AppUpdateInfoResponse> getAppUpdateInfo() async {
    return _apiService.getAppUpdateInfo();
  }

  @override
  Future<OfficeUserResponse> getOfficeUserList(Map<String, dynamic> reqBody) async {
    return _apiService.getOfficeUser(reqBody);
  }

  @override
  Future<GenerateOtpApiResponse> generateOtp(Map<String, dynamic> reqBody) async {
    return _apiService.generateOtp(reqBody);
  }
  @override
  Future<SignInResponse> verifyOtp(Map<String,dynamic> reqBody) async {
    return _apiService.verifyOtp(reqBody);
  }

  @override
  Future<DoctorProfileResponse> getDoctorProfileInfo(Map<String,dynamic> reqBody) async{
    return _apiService.getDoctorProfileInfo(reqBody);
  }

}
