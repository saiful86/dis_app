import 'package:dio/dio.dart';
import 'package:dis_mobile/data/repository/approved/approved_record_repository.dart';
import 'package:dis_mobile/data/repository/default/default_repository.dart';
import 'package:dis_mobile/data/repository/doctor/doctor_verify_data_repository.dart';
import 'package:dis_mobile/data/repository/form/form_data_repository.dart';
import 'package:dis_mobile/data/repository/forward/record_forwarded_data_repository.dart';
import 'package:dis_mobile/data/repository/recommendation/record_recommendation_data_repository.dart';
import 'package:dis_mobile/data/repository/user/user_repository.dart';
import 'package:dis_mobile/data/source/approved/remote/approved_record_remote_repository_ds.dart';
import 'package:dis_mobile/data/source/default/remote/default_remote_repository_ds.dart';
import 'package:dis_mobile/data/source/doctor/remote/doctor_verify_remote_repository_ds.dart';
import 'package:dis_mobile/data/source/form/remote/form_data_remote_repository_ds.dart';
import 'package:dis_mobile/data/source/forward/remote/record_foward_remote_repository_ds.dart';
import 'package:dis_mobile/data/source/recommendation/remote/record_recommendation_remote_repository_ds.dart';
import 'package:dis_mobile/data/source/user/remote/user_remote_repository_ds.dart';
import 'package:dis_mobile/domain/repository/approved/approved_record_respository.dart';
import 'package:dis_mobile/domain/repository/default/default_respository.dart';
import 'package:dis_mobile/domain/repository/doctor/doctor_verify_respository.dart';
import 'package:dis_mobile/domain/repository/form/form_data_respository.dart';
import 'package:dis_mobile/domain/repository/forward/record_forward_respository.dart';
import 'package:dis_mobile/domain/repository/recommendation/record_recommendation_respository.dart';
import 'package:dis_mobile/domain/repository/user/user_respository.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:dis_mobile/data/network/api_service.dart';
import 'package:dis_mobile/data/repository/province/province_repository.dart';
import 'package:dis_mobile/data/source/province/remote/province_remote_repository_ds.dart';
import 'package:dis_mobile/domain/repository/province/province_respository.dart';

List<SingleChildWidget> dataProviders = [
  ...independentServices,
  ...dependentServices,
];

List<SingleChildWidget> independentServices = [
  Provider.value(value: ApiService(Dio())),
];

List<SingleChildWidget> dependentServices = [

  ProxyProvider<ApiService, ProvinceRemoteRepositoryDataSource>(
    update: (context, ApiService source, target) =>
        ProvinceRemoteRepositoryDataSource(source),
  ),
  ProxyProvider<ProvinceRemoteRepositoryDataSource, ProvinceRepository>(
    update: (context, ProvinceRemoteRepositoryDataSource source, target) =>
        ProvinceRepositoryImpl(source),
  ),

  /* Sing In */
  ProxyProvider<ApiService, UserRemoteRepositoryDataSource>(
    update: (context, ApiService source, target) =>
        UserRemoteRepositoryDataSource(source),
  ),
  ProxyProvider<UserRemoteRepositoryDataSource, UserRepository>(
    update: (context, UserRemoteRepositoryDataSource source, target) =>
        UserRepositoryImpl(source),
  ),

  /* Default Data , Area Data*/
  ProxyProvider<ApiService, DefaultRemoteRepositoryDataSource>(
    update: (context, ApiService source, target) =>
        DefaultRemoteRepositoryDataSource(source),
  ),
  ProxyProvider<DefaultRemoteRepositoryDataSource, DefaultRepository>(
    update: (context, DefaultRemoteRepositoryDataSource source, target) =>
        DefaultRepositoryImpl(source),
  ),

  /* Save PWD Data */
  ProxyProvider<ApiService, FormDataRemoteRepositoryDataSource>(
    update: (context, ApiService source, target) =>
        FormDataRemoteRepositoryDataSource(source),
  ),
  ProxyProvider<FormDataRemoteRepositoryDataSource, FormDataRepository>(
    update: (context, FormDataRemoteRepositoryDataSource source, target) =>
        FormDataRepositoryImpl(source),
  ),

  /* Doctor Verify  */
  ProxyProvider<ApiService, DoctorVerifyRemoteRepositoryDataSource>(
    update: (context, ApiService source, target) =>
        DoctorVerifyRemoteRepositoryDataSource(source),
  ),
  ProxyProvider<DoctorVerifyRemoteRepositoryDataSource, DoctorVerifyRepository>(
    update: (context, DoctorVerifyRemoteRepositoryDataSource source, target) =>
        DoctorVerifyRepositoryImpl(source),
  ),

  /* Record Recommendation */
  ProxyProvider<ApiService, RecordRecommendationRemoteRepositoryDataSource>(
    update: (context, ApiService source, target) =>
        RecordRecommendationRemoteRepositoryDataSource(source),
  ),
  ProxyProvider<RecordRecommendationRemoteRepositoryDataSource, RecordRecommendationRepository>(
    update: (context, RecordRecommendationRemoteRepositoryDataSource source, target) =>
        RecordRecommendationRepositoryImpl(source),
  ),

  /* Record Forward */
  ProxyProvider<ApiService, RecordForwardedRemoteRepositoryDataSource>(
    update: (context, ApiService source, target) =>
        RecordForwardedRemoteRepositoryDataSource(source),
  ),
  ProxyProvider<RecordForwardedRemoteRepositoryDataSource, RecordForwardedRepository>(
    update: (context, RecordForwardedRemoteRepositoryDataSource source, target) =>
        RecordForwardedRepositoryImpl(source),
  ),

  /* Approved Record */
  ProxyProvider<ApiService, ApprovedRecordRemoteRepositoryDataSource>(
    update: (context, ApiService source, target) =>
        ApprovedRecordRemoteRepositoryDataSource(source),
  ),
  ProxyProvider<ApprovedRecordRemoteRepositoryDataSource, ApprovedRecordRepository>(
    update: (context, ApprovedRecordRemoteRepositoryDataSource source, target) =>
        ApprovedRecordRepositoryImpl(source),
  ),

];
