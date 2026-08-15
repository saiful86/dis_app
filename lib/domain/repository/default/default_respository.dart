import 'package:dis_mobile/app/model/pwd_data.dart';
import 'package:dis_mobile/data/model/area_data.dart';
import 'package:dis_mobile/data/model/dis_status.dart';
import 'package:dis_mobile/data/model/disability_data.dart';
import 'package:dis_mobile/data/model/office_contact_data.dart';
import 'package:dis_mobile/domain/utils/resource.dart';

abstract class DefaultRepository {

  Future<Resource<DisStatus>> getDisStatusGenderWise();

  Future<Resource<List<ItemData>>> getAreaData(AreaRequestData requestData);

 // Future<Resource<OfficeContactData>> getOfficeContactData();

  Future<Resource<List<ItemData>>> getDisabilityData(DisabilityDataRequest requestData);

  Future<Resource<PwdData>> transferAreaData(PwdData pwdData);

}
