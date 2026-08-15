import 'package:dis_mobile/data/model/edit_pwd_record_data.dart';
import 'package:dis_mobile/domain/repository/form/form_data_respository.dart';
import 'package:dis_mobile/domain/usecase/baseusecase.dart';
import 'package:dis_mobile/domain/utils/resource.dart';

class GetPrintedEditPwdRecordUseCase extends BaseUseCase {

  final FormDataRepository _repository;

  GetPrintedEditPwdRecordUseCase(this._repository);

  @override
  Future<Resource<EditPwdRecord>> execute({params}) {

    return _repository.getPrintedEditPwdRecords(params);

  }

}
