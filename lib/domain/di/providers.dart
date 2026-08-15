import 'package:dis_mobile/domain/repository/approved/approved_record_respository.dart';
import 'package:dis_mobile/domain/repository/default/default_respository.dart';
import 'package:dis_mobile/domain/repository/doctor/doctor_verify_respository.dart';
import 'package:dis_mobile/domain/repository/form/form_data_respository.dart';
import 'package:dis_mobile/domain/repository/forward/record_forward_respository.dart';
import 'package:dis_mobile/domain/repository/recommendation/record_recommendation_respository.dart';
import 'package:dis_mobile/domain/repository/user/user_respository.dart';
import 'package:dis_mobile/domain/usecase/app_update_info.dart';
import 'package:dis_mobile/domain/usecase/area_data.dart';
import 'package:dis_mobile/domain/usecase/area_data_transfer.dart';
import 'package:dis_mobile/domain/usecase/dis_status_data.dart';
import 'package:dis_mobile/domain/usecase/disibility_data_usecase.dart';
import 'package:dis_mobile/domain/usecase/edit_pwd_form.dart';
import 'package:dis_mobile/domain/usecase/generate_otp_for_doctor.dart';
import 'package:dis_mobile/domain/usecase/get_approved_pwd_record.dart';
import 'package:dis_mobile/domain/usecase/get_doctor_info.dart';
import 'package:dis_mobile/domain/usecase/get_edit_pwd_record.dart';
import 'package:dis_mobile/domain/usecase/get_printed_edit_pwd_record.dart';
import 'package:dis_mobile/domain/usecase/get_pwd_data_by_formid.dart';
import 'package:dis_mobile/domain/usecase/get_pwd_data_to_doctor_verify.dart';
import 'package:dis_mobile/domain/usecase/get_pwd_forwarded_record.dart';
import 'package:dis_mobile/domain/usecase/get_pwd_recommendation_record.dart';
import 'package:dis_mobile/domain/usecase/home_data.dart';
import 'package:dis_mobile/domain/usecase/office_user_usecase.dart';
import 'package:dis_mobile/domain/usecase/save_doctor_verify_pwd_data.dart';
import 'package:dis_mobile/domain/usecase/save_office_pwd_data.dart';
import 'package:dis_mobile/domain/usecase/save_online_pwd_data.dart';
import 'package:dis_mobile/domain/usecase/save_pwd_forwarded_record.dart';
import 'package:dis_mobile/domain/usecase/save_pwd_recommendation_record.dart';
import 'package:dis_mobile/domain/usecase/signin.dart';
import 'package:dis_mobile/domain/usecase/user_profile.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:dis_mobile/domain/repository/province/province_respository.dart';
import 'package:dis_mobile/domain/usecase/fetch_provinces.dart';

import '../usecase/get_pwd_verify_info.dart';
import '../usecase/get_pwd_verify_info_by_nid.dart';
import '../usecase/office_contact_data.dart';
import '../usecase/verify_otp.dart';

List<SingleChildWidget> domainProviders = [
  ...independentServices,
  ...dependentServices,
];

List<SingleChildWidget> independentServices = [];

List<SingleChildWidget> dependentServices = [
  ProxyProvider<ProvinceRepository, FetchProvincesUseCase>(
    update: (context, source, target) => FetchProvincesUseCase(source),
  ),

  /* Sign In*/
  ProxyProvider<UserRepository, SignInUseCase>(
    update: (context, source, target) => SignInUseCase(source),
  ),

  /* Verify Otp*/
  ProxyProvider<UserRepository, VerifyOtpUseCase>(
    update: (context, source, target) => VerifyOtpUseCase(source),
  ),

  /* DisStatus */
  ProxyProvider<DefaultRepository, FetchDisStatusUseCase>(
    update: (context, source, target) => FetchDisStatusUseCase(source),
  ),

  ProxyProvider<DefaultRepository, DisabilityDataUseCase>(
    update: (context, source, target) => DisabilityDataUseCase(source),
  ),

  /* Area Data */
  ProxyProvider<DefaultRepository, FetchAreaDataUseCase>(
    update: (context, source, target) => FetchAreaDataUseCase(source),
  ),

  /* Office Contact Data */
  ProxyProvider<FormDataRepository, OfficeContactDataUseCase>(
    update: (context,source, target) => OfficeContactDataUseCase(source),
  ),

  /* Save PWD Form Data */
  ProxyProvider<FormDataRepository, SaveOfficePWDFormUseCase>(
    update: (context, FormDataRepository source, target) => SaveOfficePWDFormUseCase(source),
  ),

  ProxyProvider<FormDataRepository, SaveOnlinePWDDataUseCase>(
    update: (context, FormDataRepository source, target) => SaveOnlinePWDDataUseCase(source),
  ),

  ProxyProvider<FormDataRepository, GetPWDVerifyInfoUseCase>(
    update: (context, FormDataRepository source, target) => GetPWDVerifyInfoUseCase(source),
  ),

  /* Doctor Verify */
  ProxyProvider<DoctorVerifyRepository, GetPwdDataToDoctorVerifyUseCase>(
    update: (context, DoctorVerifyRepository source, target) => GetPwdDataToDoctorVerifyUseCase(source),
  ),
  ProxyProvider<DoctorVerifyRepository, SaveDoctorVerifyPWDDataUseCase>(
    update: (context, DoctorVerifyRepository source, target) => SaveDoctorVerifyPWDDataUseCase(source),
  ),
  ProxyProvider<DoctorVerifyRepository, GetPwdDataByFormIdUseCase>(
    update: (context, DoctorVerifyRepository source, target) => GetPwdDataByFormIdUseCase(source),
  ),

  ProxyProvider<DefaultRepository, TransferAreaDataUseCase>(
    update: (context, DefaultRepository source, target) => TransferAreaDataUseCase(source),
  ),

  ProxyProvider<RecordRecommendationRepository, GetPwdRecommendationRecordUseCase>(
    update: (context, RecordRecommendationRepository source, target) => GetPwdRecommendationRecordUseCase(source),
  ),

  ProxyProvider<RecordRecommendationRepository, SavePwdRecommendationRecordUseCase>(
    update: (context, RecordRecommendationRepository source, target) => SavePwdRecommendationRecordUseCase(source),
  ),

  ProxyProvider<RecordForwardedRepository, GetPwdForwardedRecordUseCase>(
    update: (context, RecordForwardedRepository source, target) => GetPwdForwardedRecordUseCase(source),
  ),

  ProxyProvider<RecordForwardedRepository, SavePwdForwardedRecordUseCase>(
    update: (context, RecordForwardedRepository source, target) => SavePwdForwardedRecordUseCase(source),
  ),

  ProxyProvider<ApprovedRecordRepository, GetApprovedPwdRecordUseCase>(
    update: (context, ApprovedRecordRepository source, target) => GetApprovedPwdRecordUseCase(source),
  ),

  ProxyProvider<UserRepository, HomeDataUseCase>(
    update: (context, UserRepository source, target) => HomeDataUseCase(source),
  ),

  ProxyProvider<UserRepository, UserProfileUseCase>(
    update: (context, UserRepository source, target) => UserProfileUseCase(source),
  ),
  ProxyProvider<DoctorVerifyRepository, GetDoctorInfoUseCase>(
    update: (context, DoctorVerifyRepository source, target) => GetDoctorInfoUseCase(source),
  ),

  ProxyProvider<FormDataRepository, GetEditPwdRecordUseCase>(
    update: (context,source, target) => GetEditPwdRecordUseCase(source),
  ),

  ProxyProvider<FormDataRepository, EditPwdFormUseCase>(
    update: (context,source, target) => EditPwdFormUseCase(source),
  ),
  ProxyProvider<FormDataRepository, GetPrintedEditPwdRecordUseCase>(
    update: (context,source, target) => GetPrintedEditPwdRecordUseCase(source),
  ),
  ProxyProvider<UserRepository, AppUpdateInfoUseCase>(
    update: (context,source, target) => AppUpdateInfoUseCase(source),
  ),

  ProxyProvider<UserRepository, OfficeUserListUseCase>(
    update: (context,source, target) => OfficeUserListUseCase(source),
  ),

  ProxyProvider<FormDataRepository, GetPwdVerifyInfoByNidUseCase>(
    update: (context, FormDataRepository source, target) => GetPwdVerifyInfoByNidUseCase(source),
  ),
  ProxyProvider<UserRepository, GenerateOtpUseCase>(
    update: (context, UserRepository source, target) => GenerateOtpUseCase(source),
  ),
];
