import 'package:dis_mobile/domain/model/common_response.dart';
import 'package:dis_mobile/domain/repository/form/form_data_respository.dart';
import 'package:dis_mobile/domain/usecase/baseusecase.dart';
import 'package:dis_mobile/domain/utils/resource.dart';

class EditPwdFormUseCase extends BaseUseCase {

  final FormDataRepository _repository;

  EditPwdFormUseCase(this._repository);

  @override
  Future<Resource<CommonResponse>> execute({params}) {
    print('Form Id : ${params.formId}');
    return _repository.editPwdForm(params.formId,params.reqBody);
  }

}
