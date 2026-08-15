import 'package:dis_mobile/data/model/office_user_list.dart';
import 'package:dis_mobile/data/model/user.dart';
import 'package:dis_mobile/domain/model/app_update_info.dart';
import 'package:dis_mobile/domain/model/common_response.dart';
import 'package:dis_mobile/domain/utils/resource.dart';

import '../../../data/model/generate_otp.dart';
import '../../../data/network/response/generate_otp_response.dart';

abstract class UserRepository {

  Future<Resource<User>> getLogin(Map<String, dynamic> map);

  Future<Resource<User>> verifyOtp(Map<String, dynamic> map);

  Future<Resource<GenerateOtpData>> generateOtp(Map<String, dynamic> map);

  Future<Resource<User>> getUserDashboardData(Map<String, dynamic> map);

  Future<Resource<User>> getUserProfileInfo(Map<String, dynamic> map);

  Future<Resource<AppUpdateInfo>> getAppUpdateInfo();

  Future<Resource<OfficeUserList>> getOfficeUserList(Map<String, dynamic> map);

  Future<Resource<CommonResponse>> updateUserProfile(int userId, Map<String, dynamic> map);

  Future<Resource<CommonResponse>> updateDoctorProfile(int userId, Map<String, dynamic> map);

  Future<Resource<User>> getDoctorProfileInfo(Map<String, dynamic> map);

}
