import 'package:dis_mobile/app/model/pwd_data.dart';
import 'package:dis_mobile/data/model/area_data.dart';
import 'package:dis_mobile/data/model/disability_data.dart';
import 'package:dis_mobile/data/network/response/area_data_response.dart';
import 'package:dis_mobile/data/network/response/dis_status_response.dart';

import '../../model/office_contact_data.dart';

abstract class DefaultRepoDataStoreRemote {

  Future<DisStatusResponse> getDisStatusGenderWise();

  Future<AreaDataResponse> getAreaData();

}

abstract class DefaultLocalDataStoreRemote {

  Future<List<ItemData>> getAreaData(AreaRequestData requestData);

 // Future<List<OfficeContactData>?> getOfficeContactData();

  Future<List<ItemData>> getDisabilityData(DisabilityDataRequest requestData);

  Future<PwdData> transferAreaData(PwdData requestData);

}
