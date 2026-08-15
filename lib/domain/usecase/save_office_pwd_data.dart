import 'package:dis_mobile/domain/model/common_response.dart';
import 'package:dis_mobile/domain/repository/form/form_data_respository.dart';
import 'package:dis_mobile/domain/usecase/baseusecase.dart';
import 'package:dis_mobile/domain/utils/resource.dart';

class SaveOfficePWDFormUseCase extends BaseUseCase {

  final FormDataRepository _formDataRepository;

  SaveOfficePWDFormUseCase(this._formDataRepository);

  @override
  Future<Resource<CommonResponse>> execute({ params}) {

    if(params.byOfficeUser){

      return _formDataRepository.saveOfficePWDData(params.reqBody);

    }else{

      return _formDataRepository.saveOnlinePWDData(params.reqBody);

    }
  }
  
}
