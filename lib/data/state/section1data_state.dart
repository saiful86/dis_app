import 'package:dis_mobile/app/model/section1.dart';
import 'package:dis_mobile/data/state/base_state.dart';

class Section1DataState extends BaseState<Section1> {
  Section1DataState({message =  "", isSuccess =  false, Section1? data})
      : super(message: message, isSuccess: isSuccess, data: data);
}
