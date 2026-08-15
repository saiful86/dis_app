
import 'package:dis_mobile/app/model/pwd_data.dart';
import 'package:dis_mobile/data/state/doctor_verify_pwd_data_state.dart';
import 'package:dis_mobile/generated/l10n.dart';
import 'package:rxdart/rxdart.dart';
import 'package:dis_mobile/app/base/base_vm.dart';
//import 'dart:developer' as developer;

class DoctorVerifyFormSection3VM extends BaseVM {

  final PwdData _pwdData;

  DoctorVerifyFormSection3VM(this._pwdData, {busy = false}) : super(busy: busy);

  PwdData get pwdData => _pwdData;

  final PublishSubject<DoctorVerifyPWDDataState> _section3DataState =
      PublishSubject<DoctorVerifyPWDDataState>();

  Stream<DoctorVerifyPWDDataState> get section3DataState => _section3DataState.stream;

  bool submit( S localisation ) {

    _section3DataState.add(DoctorVerifyPWDDataState(
        isSuccess: true,
        message: '',
        data: _pwdData));

    // Add data from the stream to the PublishSubject
    //section3DataState.listen(_section3DataState.sink.add);

    return false;
  }

}
