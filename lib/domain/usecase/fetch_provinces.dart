import 'package:dis_mobile/domain/model/province.dart';
import 'package:dis_mobile/domain/repository/province/province_respository.dart';
import 'package:dis_mobile/domain/usecase/baseusecase.dart';
import 'package:dis_mobile/domain/utils/resource.dart';

class FetchProvincesUseCase extends BaseUseCase {
  final ProvinceRepository _provinceRepository;

  FetchProvincesUseCase(this._provinceRepository);

  @override
  Future<Resource<List<Province>>> execute({params}) {
    return _provinceRepository.getProvinceList();
  }

}
