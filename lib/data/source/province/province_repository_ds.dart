import 'package:dis_mobile/data/network/response/province_response.dart';

abstract class ProvinceRepoDataStoreRemote {
  Future<ProvinceResponse> getProvinces();
}

abstract class ProvinceLocalDataStoreRemote {}
