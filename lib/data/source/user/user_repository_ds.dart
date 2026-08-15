import 'package:dis_mobile/data/network/response/app_update_info_response.dart';
import 'package:dis_mobile/data/network/response/common_response.dart';
import 'package:dis_mobile/data/network/response/office_user_response.dart';
import 'package:dis_mobile/data/network/response/signin_response.dart';
import 'package:dis_mobile/data/network/response/user_dashboard_response.dart';
import 'package:dis_mobile/data/network/response/user_profile_response.dart';

abstract class UserRepoDataStoreRemote {

  Future<SignInResponse> getLogin(Map<String,dynamic> map);

  Future<UserDashboardDataResponse> getUserDashboardData(Map<String,dynamic> map);

  Future<UserProfileResponse> getUserProfileInfo(Map<String,dynamic> map);

  Future<AppUpdateInfoResponse> getAppUpdateInfo();

  Future<OfficeUserResponse> getOfficeUserList(Map<String,dynamic> map);

  Future<CommonDataResponse> updateUserProfile(int userId, Map<String,dynamic> map);

  Future<CommonDataResponse> updateDoctorProfile(int userId, Map<String,dynamic> map);

}

abstract class UserLocalDataStoreRemote {}
