import 'package:dis_mobile/data/model/user.dart';
import 'package:dis_mobile/data/state/base_state.dart';

class SignInDataState extends BaseState<User> {
  SignInDataState({message = "", isSuccess = false, User? data})
      : super(message: message, isSuccess: isSuccess, data: data);
}
