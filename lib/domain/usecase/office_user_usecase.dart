import 'package:dis_mobile/data/model/dis_status.dart';
import 'package:dis_mobile/data/model/office_user_list.dart';
import 'package:dis_mobile/domain/repository/default/default_respository.dart';
import 'package:dis_mobile/domain/repository/user/user_respository.dart';
import 'package:dis_mobile/domain/usecase/baseusecase.dart';
import 'package:dis_mobile/domain/utils/resource.dart';

class OfficeUserListUseCase extends BaseUseCase {

  final UserRepository _userRepository;

  OfficeUserListUseCase(this._userRepository);

  @override
  Future<Resource<OfficeUserList>> execute({params}) {

    return _userRepository.getOfficeUserList(params);
  }
}
