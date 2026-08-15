import 'package:dis_mobile/app/model/section2.dart';
import 'package:dis_mobile/data/state/base_state.dart';

class Section2DataState extends BaseState<Section2> {
  Section2DataState({message = "", isSuccess =  false, Section2? data})
      : super(message: message, isSuccess: isSuccess, data: data);
}
