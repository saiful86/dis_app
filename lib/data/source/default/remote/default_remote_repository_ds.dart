import 'package:dis_mobile/data/network/api_service.dart';
import 'package:dis_mobile/data/network/response/area_data_response.dart';
import 'package:dis_mobile/data/network/response/dis_status_response.dart';
import 'package:dis_mobile/data/network/response/signin_response.dart';
import '../default_repository_ds.dart';

class DefaultRemoteRepositoryDataSource extends DefaultRepoDataStoreRemote {
  final ApiService _apiService;

  DefaultRemoteRepositoryDataSource(this._apiService);

  @override
  Future<DisStatusResponse> getDisStatusGenderWise() async {
    return _apiService.getDisStatusGenderWise();
  }

  @override
  Future<AreaDataResponse> getAreaData() async {
    print("DefaultRemoteRepositoryDataSource getAreaData");
    return _apiService.getAreaData();
  }
}
