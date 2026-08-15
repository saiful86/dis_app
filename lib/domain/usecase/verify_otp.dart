import 'package:dis_mobile/data/model/user.dart';
import 'package:dis_mobile/domain/repository/user/user_respository.dart';
import 'package:dis_mobile/domain/usecase/baseusecase.dart';
import 'package:dis_mobile/domain/utils/resource.dart';

import '../../data/model/generate_otp.dart';
import '../../data/network/response/generate_otp_response.dart';

class VerifyOtpUseCase extends BaseUseCase {
  final UserRepository _userRepository;

  VerifyOtpUseCase(this._userRepository);

  @override
  Future<Resource<User>> execute({params}) {
    //print('SignInUseCase  execute ${params}');
    return _userRepository.verifyOtp(params);
  }
}
