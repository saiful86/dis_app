import 'package:dis_mobile/data/model/user.dart';
import 'package:dis_mobile/domain/repository/user/user_respository.dart';
import 'package:dis_mobile/domain/usecase/baseusecase.dart';
import 'package:dis_mobile/domain/utils/resource.dart';

class HomeDataUseCase extends BaseUseCase {

  final UserRepository _userRepository;

  HomeDataUseCase(this._userRepository);

  @override
  Future<Resource<User>> execute({ params}) {

    return _userRepository.getUserDashboardData(params);

  }
  
}
