import 'package:dis_mobile/app/model/pwd_data.dart';
import 'package:dis_mobile/data/state/doctor_verify_pwd_data_state.dart';
import 'package:rxdart/rxdart.dart';
import 'package:dis_mobile/app/base/base_vm.dart';

class DoctorVerifyFormIntroVM extends BaseVM {

  final PwdData _pwdData;

  DoctorVerifyFormIntroVM(this._pwdData, {busy = false}) : super(busy: busy);

  final PublishSubject<DoctorVerifyPWDDataState> _introDataState =
      PublishSubject<DoctorVerifyPWDDataState>();

  Stream<DoctorVerifyPWDDataState> get introDataState => _introDataState.stream;


  PwdData get pwdData => _pwdData;

  bool submit() {

    _introDataState.add(DoctorVerifyPWDDataState(
        isSuccess: true,
        data:_pwdData));

    return true;
  }

}
