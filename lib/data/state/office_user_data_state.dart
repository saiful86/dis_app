import 'package:dis_mobile/data/model/user.dart';
import 'package:dis_mobile/data/state/base_state.dart';

class OfficeUserDataState extends BaseState<User> {
  OfficeUserDataState({message = "", isSuccess =  false, User? data})
      : super(message: message, isSuccess: isSuccess, data: data);
}
