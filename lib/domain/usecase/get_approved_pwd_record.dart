import 'package:dis_mobile/data/model/approved_pwd_record_data.dart';
import 'package:dis_mobile/domain/repository/approved/approved_record_respository.dart';
import 'package:dis_mobile/domain/usecase/baseusecase.dart';
import 'package:dis_mobile/domain/utils/resource.dart';

class GetApprovedPwdRecordUseCase extends BaseUseCase {

  final ApprovedRecordRepository _repository;

  GetApprovedPwdRecordUseCase(this._repository);

  @override
  Future<Resource<ApprovedPwdRecord>> execute({params}) {
    return _repository.getApprovedPwdRecord(params);
  }

}
