import 'package:dis_mobile/data/model/doctor.dart';
import 'package:dis_mobile/domain/repository/doctor/doctor_verify_respository.dart';
import 'package:dis_mobile/domain/usecase/baseusecase.dart';
import 'package:dis_mobile/domain/utils/resource.dart';

class GetDoctorInfoUseCase extends BaseUseCase {

  final DoctorVerifyRepository _repository;

  GetDoctorInfoUseCase(this._repository);

  @override
  Future<Resource<DoctorInfo>> execute({ params}) {

    return _repository.getDoctorInfo(params);
  }

}
