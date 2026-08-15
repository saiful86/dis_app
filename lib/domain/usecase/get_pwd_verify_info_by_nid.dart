
import 'package:dis_mobile/domain/usecase/baseusecase.dart';
import 'package:dis_mobile/domain/utils/resource.dart';
import '../../app/model/pwd_verify_data.dart';
import '../../app/model/pwd_verify_data_by_nid.dart';
import '../repository/form/form_data_respository.dart';

class GetPwdVerifyInfoByNidUseCase extends BaseUseCase {

  final FormDataRepository _repository;

  GetPwdVerifyInfoByNidUseCase(this._repository);

  @override
  Future<Resource<PWDVerifyDataByNid>> execute({params}) {

    return _repository.getPwdVerifyInformationByNid(params);

  }

}
