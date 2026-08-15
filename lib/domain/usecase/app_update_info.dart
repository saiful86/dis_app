import 'package:dis_mobile/data/model/user.dart';
import 'package:dis_mobile/domain/model/app_update_info.dart';
import 'package:dis_mobile/domain/repository/user/user_respository.dart';
import 'package:dis_mobile/domain/usecase/baseusecase.dart';
import 'package:dis_mobile/domain/utils/resource.dart';

class AppUpdateInfoUseCase extends BaseUseCase {

  final UserRepository _userRepository;

  AppUpdateInfoUseCase(this._userRepository);

  @override
  Future<Resource<AppUpdateInfo>> execute({ params}) {

    return _userRepository.getAppUpdateInfo();

  }
  
}
