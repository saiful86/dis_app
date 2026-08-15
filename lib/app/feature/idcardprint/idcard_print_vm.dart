import 'package:dis_mobile/data/model/user.dart';
import 'package:dis_mobile/app/base/base_vm.dart';

class IDCardPrintVM extends BaseVM {

  final User _user;

  IDCardPrintVM(this._user,{busy = false}) : super(busy: busy);

  @override
  void initState() {
    super.initState();
    print('initState');
  }

  User get user => _user;


  @override
  void dispose() {
    print(' Records vm dispose');
    super.dispose();
  }

}
