import 'package:dis_mobile/data/model/dis_status.dart';
import 'package:dis_mobile/domain/repository/default/default_respository.dart';
import 'package:dis_mobile/domain/usecase/baseusecase.dart';
import 'package:dis_mobile/domain/utils/resource.dart';

class FetchDisStatusUseCase extends BaseUseCase {

  final DefaultRepository _defaultRepository;

  FetchDisStatusUseCase(this._defaultRepository);

  @override
  Future<Resource<DisStatus>> execute({params}) {

    return _defaultRepository.getDisStatusGenderWise();

  }
}
