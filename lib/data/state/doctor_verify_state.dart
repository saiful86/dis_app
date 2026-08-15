import 'package:dis_mobile/data/state/base_state.dart';

class DoctorVerifyDataState extends BaseState<String> {
  DoctorVerifyDataState({message= "", isSuccess= false, String? data})
      : super(message: message, isSuccess: isSuccess, data: data);
}
