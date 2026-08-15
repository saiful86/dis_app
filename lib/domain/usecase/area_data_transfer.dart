import 'package:dis_mobile/app/model/pwd_data.dart';
import 'package:dis_mobile/domain/repository/default/default_respository.dart';
import 'package:dis_mobile/domain/usecase/baseusecase.dart';
import 'package:dis_mobile/domain/utils/resource.dart';

class TransferAreaDataUseCase extends BaseUseCase {

  final DefaultRepository _defaultRepository;

  TransferAreaDataUseCase(this._defaultRepository);

  @override
  Future<Resource<PwdData>> execute({params}) {

    return _defaultRepository.transferAreaData(params);
  }
}
