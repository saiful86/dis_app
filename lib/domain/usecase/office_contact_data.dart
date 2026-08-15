import 'package:dis_mobile/data/model/area_data.dart';
import 'package:dis_mobile/domain/repository/default/default_respository.dart';
import 'package:dis_mobile/domain/usecase/baseusecase.dart';
import 'package:dis_mobile/domain/utils/resource.dart';
import '../../data/model/office_contact_data.dart';
import '../repository/form/form_data_respository.dart';

class OfficeContactDataUseCase extends BaseUseCase {

  final FormDataRepository _repository;

  OfficeContactDataUseCase(this._repository);

  @override
  Future<Resource<OfficeContactData>> execute({params}) {

    return _repository.getOfficeContactData(params);
  }
}
