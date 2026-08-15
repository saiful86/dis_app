import 'package:dis_mobile/app/helpers/enums.dart';
import 'package:dis_mobile/app/model/section3.dart';
import 'package:dis_mobile/data/state/base_state.dart';

class Section3DataState extends BaseState<Section3> {
  Section3DataState({message = "", isSuccess = false, Section3? data, actionType = ActionType.NoAction})
      : super(message: message, isSuccess: isSuccess, data: data,actionType: actionType);
}
