import 'package:dis_mobile/domain/repository/user/user_respository.dart';
import 'package:dis_mobile/domain/usecase/baseusecase.dart';
import 'package:dis_mobile/domain/utils/resource.dart';

class UserProfileUseCase extends BaseUseCase {

  final UserRepository _userRepository;

  UserProfileUseCase(this._userRepository);

  @override
  Future<Resource<dynamic>>? execute({params}) {

    if(params.actionType=='view'){
      return _userRepository.getUserProfileInfo(params.reqBody);
    }else if(params.actionType=='edit'){
      return _userRepository.updateUserProfile(params.userId, params.reqBody);
    }else if(params.actionType=='d_view'){
      return _userRepository.getDoctorProfileInfo(params.reqBody);
    }else if(params.actionType=='d_edit'){
      return _userRepository.updateDoctorProfile(params.userId, params.reqBody);
    }else{
      return null;
    }
  }
}

