import 'package:dis_mobile/data/model/area_data.dart';
import 'package:dis_mobile/domain/repository/default/default_respository.dart';
import 'package:dis_mobile/domain/usecase/baseusecase.dart';
import 'package:dis_mobile/domain/utils/resource.dart';

class DisabilityDataUseCase extends BaseUseCase {

  final DefaultRepository _defaultRepository;

  DisabilityDataUseCase(this._defaultRepository);

  @override
  Future<Resource<List<ItemData>>> execute({params}) async {

    return _defaultRepository.getDisabilityData(params);
  }
}
