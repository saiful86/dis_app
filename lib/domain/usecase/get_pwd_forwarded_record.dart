import 'package:dis_mobile/data/model/pwd_record_for_forwarded.dart';
import 'package:dis_mobile/domain/repository/forward/record_forward_respository.dart';
import 'package:dis_mobile/domain/usecase/baseusecase.dart';
import 'package:dis_mobile/domain/utils/resource.dart';

class GetPwdForwardedRecordUseCase extends BaseUseCase {

  final RecordForwardedRepository _repository;

  GetPwdForwardedRecordUseCase(this._repository);

  @override
  Future<Resource<PwdRecordForForwarded>> execute({params}) {
    return _repository.getPwdForwardedRecord(params);
  }

}
