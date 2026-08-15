import 'package:dis_mobile/app/helpers/enums.dart';
import 'package:dis_mobile/app/model/pwd_data.dart';
import 'package:dis_mobile/data/state/base_state.dart';

class DoctorVerifyPWDDataState extends BaseState<PwdData> {
  DoctorVerifyPWDDataState({message= "", isSuccess= false, PwdData? data, actionType=ActionType.NoAction})
      : super(message: message, isSuccess: isSuccess, data: data,actionType: actionType);
}
