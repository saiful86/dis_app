import 'package:dis_mobile/app/helpers/enums.dart';
import 'package:dis_mobile/app/model/intro.dart';
import 'package:dis_mobile/data/state/base_state.dart';

class IntroDataState extends BaseState<Intro> {
  IntroDataState({message = "", isSuccess = false, Intro? data,actionType = ActionType.NoAction})
      : super(message: message, isSuccess: isSuccess, data: data, actionType:actionType );
}
