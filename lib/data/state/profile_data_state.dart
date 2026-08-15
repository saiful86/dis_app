import 'package:dis_mobile/app/helpers/enums.dart';
import 'package:dis_mobile/data/model/user.dart';
import 'package:dis_mobile/data/state/base_state.dart';

class ProfileDataState extends BaseState<User> {
  ProfileDataState({message= "", isSuccess= false, User? data, actionType = ActionType.NoAction})
      : super(message: message, isSuccess: isSuccess, data: data,actionType:actionType);
}
