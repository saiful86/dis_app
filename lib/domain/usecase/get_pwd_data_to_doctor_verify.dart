import 'package:dis_mobile/data/model/pwd_data_to_doctor_verify_data.dart';
import 'package:dis_mobile/domain/repository/doctor/doctor_verify_respository.dart';
import 'package:dis_mobile/domain/usecase/baseusecase.dart';
import 'package:dis_mobile/domain/utils/resource.dart';

class GetPwdDataToDoctorVerifyUseCase extends BaseUseCase {
  final DoctorVerifyRepository _repository;

  GetPwdDataToDoctorVerifyUseCase(this._repository);

  @override
  Future<Resource<DoctorVerifyData>> execute({params}) {
    return _repository.getPwdDataToDoctorVerify(params);
  }

}
