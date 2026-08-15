import 'package:dis_mobile/app/model/pwd_data.dart';
import 'package:dis_mobile/domain/repository/doctor/doctor_verify_respository.dart';
import 'package:dis_mobile/domain/usecase/baseusecase.dart';
import 'package:dis_mobile/domain/utils/resource.dart';

class GetPwdDataByFormIdUseCase extends BaseUseCase {

  final DoctorVerifyRepository _repository;

  GetPwdDataByFormIdUseCase(this._repository);

  @override
  Future<Resource<PwdData>> execute({params}) {
    return _repository.getPwdDataByFormId(params);
  }

}
