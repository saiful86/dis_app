import 'package:dis_mobile/app/helpers/shared_preference.dart';
import 'package:rxdart/rxdart.dart';
import 'package:dis_mobile/app/base/base_vm.dart';

class SplashVM extends BaseVM {
  PublishSubject<bool> _onBoardUserObservable = PublishSubject<bool>();

  PublishSubject<bool> get onBoardUser => _onBoardUserObservable;

  @override
  void initState() {
    super.initState();
    navigateToStep1();
  }

  void navigateToStep1() {
    addCompositeDisposable(
        Rx.timer(true, Duration(seconds: 3)).listen((status) {
          if (status) {
            UserPreferences preferences = new UserPreferences();
             preferences.getUser().then((user){
               if(user!=null && user.id!=null && user.name!=null && user.name!.isNotEmpty){
                  _onBoardUserObservable.add(true);
                }else{
                  _onBoardUserObservable.add(false);
                }
             });
          }else{
            _onBoardUserObservable.add(false);
          }
        }
    ));
  }

  @override
  void dispose() {
    _onBoardUserObservable.close();
    super.dispose();
  }
}
