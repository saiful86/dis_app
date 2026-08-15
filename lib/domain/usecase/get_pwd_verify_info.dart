
import 'package:dis_mobile/domain/usecase/baseusecase.dart';
import 'package:dis_mobile/domain/utils/resource.dart';
import '../../app/model/pwd_verify_data.dart';
import '../repository/form/form_data_respository.dart';

class GetPWDVerifyInfoUseCase extends BaseUseCase {

  final FormDataRepository _repository;

  GetPWDVerifyInfoUseCase(this._repository);

  @override
  Future<Resource<PWDVerifyData>> execute({params}) {

    return _repository.getPwdVerifyInformation(params);

  }

}
