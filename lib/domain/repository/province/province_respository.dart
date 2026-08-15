import 'package:dis_mobile/domain/model/province.dart';
import 'package:dis_mobile/domain/utils/resource.dart';

abstract class ProvinceRepository {
  Future<Resource<List<Province>>> getProvinceList();
}
