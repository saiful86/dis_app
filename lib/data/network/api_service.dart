import 'package:dio/dio.dart';
import 'package:dis_mobile/data/network/response/app_update_info_response.dart';
import 'package:dis_mobile/data/network/response/approved_pwd_data_response.dart';
import 'package:dis_mobile/data/network/response/area_data_response.dart';
import 'package:dis_mobile/data/network/response/common_response.dart';
import 'package:dis_mobile/data/network/response/dis_status_response.dart';
import 'package:dis_mobile/data/network/response/doctor_info_response.dart';
import 'package:dis_mobile/data/network/response/doctor_profile_response.dart';
import 'package:dis_mobile/data/network/response/edit_pwd_data_response.dart';
import 'package:dis_mobile/data/network/response/form_data_response.dart';
import 'package:dis_mobile/data/network/response/generate_otp_response.dart';
import 'package:dis_mobile/data/network/response/get_office_address_response.dart';
import 'package:dis_mobile/data/network/response/get_pwd_verify_data_by_nid_response.dart';
import 'package:dis_mobile/data/network/response/get_pwd_verify_data_response.dart';
import 'package:dis_mobile/data/network/response/office_user_response.dart';
import 'package:dis_mobile/data/network/response/pwd_data_response.dart';
import 'package:dis_mobile/data/network/response/pwd_data_to_doctor_verify_response.dart';
import 'package:dis_mobile/data/network/response/pwd_data_to_forwarded_response.dart';
import 'package:dis_mobile/data/network/response/pwd_data_to_recommendation_response.dart';
import 'package:dis_mobile/data/network/response/user_profile_response.dart';
import 'package:retrofit/retrofit.dart';
import 'response/province_response.dart';
import 'response/signin_response.dart';
import 'response/user_dashboard_response.dart';
part 'api_service.g.dart';

/*
flutter pub run build_runner build
or
flutter pub run build_runner build --delete-conflicting-outputs
//https://pub.dev/packages/retrofit
//@RestApi(baseUrl: "https://dev.farizdotid.com/api")
 */

@RestApi(baseUrl: "http://43.229.15.162/api")
abstract class ApiService {

  factory ApiService(Dio dio, {String? baseUrl = "http://43.229.15.162/api"}) {
    dio.options = BaseOptions(
        receiveTimeout: Duration(milliseconds: 35000),
        connectTimeout: Duration(milliseconds: 35000),
        contentType: 'application/json',
        headers: {
          'Authorization': 'Basic ZGlzbW9iYXBpdXNlcjpEaXNNb2IjMjAyNjAxQA==',
          'X-ApiKey': 'RGlzTW9iQXBpVXNlcjIwMjYwMQ==',
          'Content-Type': 'application/json'
        }
    );
    return _ApiService(dio, baseUrl: baseUrl??"http://43.229.15.162/api");
  }

  @GET("/daerahindonesia/provinsi")
  Future<ProvinceResponse> getProvince();

  //@Header("Content-Type") String contentType )
  @POST("/ApiLogin")
  Future<SignInResponse> getLogin(@Body() Map<String, dynamic> reqBody);

  @GET("/ApiHomeTotalStats")
  Future<DisStatusResponse> getDisStatusGenderWise();

  @GET("/ApiGetAreaData")
  Future<AreaDataResponse> getAreaData();

  @POST("/ApiSaveOfficePwdData")
  Future<FormDataResponse> saveOfficePWDData(@Body() Map<String, dynamic> reqBody);

  @POST("/ApiSaveOnlinePwdData")
  Future<FormDataResponse> saveOnlinePWDData(@Body() Map<String, dynamic> reqBody);

  @POST("/ApiGetPwdDataToDoctorVerify")
  Future<PwdDataToDoctorVerifyResponse> getPwdDataToDoctorVerify(@Body() Map<String, dynamic> reqBody);

  @PUT("/ApiSaveDoctorVerificationPwdData")
  Future<CommonDataResponse> saveDoctorVerificationPwdData(@Body() Map<String, dynamic> reqBody, @Query("FormId") String formId);

  @POST("/ApiGetPwdDataByFormId")
  Future<PWDDataResponse> getPwdDataByFormId(@Body() Map<String, dynamic> reqBody);

 /* @MultiPart()
  @PUT(APIMethods.UPLOAD_PROFILE_PIC)
  Future<CommonDataResponse> uploadProfilePic(@Path("userId") int userId, @Part() MultipartFile image);
*/

  @POST("/ApiGetPwdDataToApprove")
  Future<PwdDataForRecommendationResponse> getPwdDataForRecommendation(@Body() Map<String, dynamic> reqBody);

  /* Save Approve or recommend record*/
  @POST("/ApiSaveOfficeApprovePwdData")
  Future<CommonDataResponse> saveOfficeApprovePwdData(@Body() Map<String, dynamic> reqBody);

  @POST("/ApiGetOnlinePwdDataToSsoForward")
  Future<PwdDataForForwardedResponse> getPwdDataForForward(@Body() Map<String, dynamic> reqBody);

  @POST("/ApiSaveOfficeForwardOnlinePwdData")
  Future<CommonDataResponse> savePwdDataForForward(@Body() Map<String, dynamic> reqBody);

  @POST("/ApiGetApprovedPwdData")
  Future<ApprovedPwdDataResponse> getApprovedPwdData(@Body() Map<String, dynamic> reqBody);

  @POST("/ApiGetOfficeUserDashboard")
  Future<UserDashboardDataResponse> getOfficeUserDashboard(@Body() Map<String, dynamic> reqBody);

  @POST("/ApiGetOfficeUserProfile")
  Future<UserProfileResponse> getUserProfile(@Body() Map<String, dynamic> reqBody);

  @PUT("/ApiUpdateOfficeUserProfile")
  Future<CommonDataResponse> updateUserProfile(@Query("OfficeUserId") int userId, @Body() Map<String, dynamic> reqBody);

  @PUT("/doctor/profile/update")
  Future<CommonDataResponse> updateDoctorProfile(@Query("UserId") int userId, @Body() Map<String, dynamic> reqBody);

  @POST("/ApiGetDoctorInfo")
  Future<DoctorInfoResponse> getDoctorInfo(@Body() Map<String, dynamic> reqBody);

  @POST("/ApiGetPwdDataToEdit")
  Future<EditPwdDataResponse> getEditPwdRecords(@Body() Map<String, dynamic> reqBody);

  @POST("/ApiGetPwdPrintedDataToEdit")
  Future<EditPwdDataResponse> getPrintedEditPwdRecords(@Body() Map<String, dynamic> reqBody);

  @PUT("/ApiUpdateOfficePwdData")
  Future<CommonDataResponse> editPwdForm(@Query("FormId") String formId, @Body() Map<String, dynamic> reqBody);

  @GET("/ApiAppUpdateInfo")
  Future<AppUpdateInfoResponse> getAppUpdateInfo();

  @POST("/ApiGetOfficeUser")
  Future<OfficeUserResponse> getOfficeUser(@Body() Map<String, dynamic> reqBody);

  @POST("/ApiGetPwdDataByDisId")
  Future<GetPwdVerifyDataResponse> getPwdVerifyInfo(@Body() Map<String, dynamic> reqBody);

  @POST("/ApiGetPwdDataByNid")
  Future<GetPwdVerifyDataByNidResponse> getPwdVerifyInfoByNid(@Body() Map<String, dynamic> reqBody);

  @POST("/ApiGetOfficeAddress")
  Future<GetOfficeAddressApiResponse> getOfficeAddress(@Body() Map<String, dynamic> reqBody);

  @POST("/doctor/otp/generate")
  Future<GenerateOtpApiResponse> generateOtp(@Body() Map<String, dynamic> reqBody);

  @POST("/doctor/otp/verify")
  Future<SignInResponse> verifyOtp(@Body() Map<String, dynamic> reqBody);

  @POST("/doctor/profile/data")
  Future<DoctorProfileResponse> getDoctorProfileInfo(@Body() Map<String, dynamic> reqBody);
}
