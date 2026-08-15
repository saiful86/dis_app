import 'package:dis_mobile/domain/model/common_response.dart';
import 'package:dis_mobile/domain/repository/form/form_data_respository.dart';
import 'package:dis_mobile/domain/usecase/baseusecase.dart';
import 'package:dis_mobile/domain/utils/resource.dart';

class SaveOnlinePWDDataUseCase extends BaseUseCase {

  final FormDataRepository _formDataRepository;

  SaveOnlinePWDDataUseCase(this._formDataRepository);

  @override
  Future<Resource<CommonResponse>> execute({params}) {
    return _formDataRepository.saveOnlinePWDData(params);
  }
  
}
