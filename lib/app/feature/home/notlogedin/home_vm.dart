import 'package:dis_mobile/app/base/base_vm.dart';
import 'package:dis_mobile/data/model/dis_status.dart';
import 'package:dis_mobile/domain/usecase/dis_status_data.dart';

class HomeVM extends BaseVM {

  final FetchDisStatusUseCase _fetchDisStatusUseCase;

  HomeVM(this._fetchDisStatusUseCase, {busy = false}) : super(busy: busy){
    getDisStatusList();
  }

  DisStatus _disStatus = DisStatus(male:1809304,female:1150953,thirdGender:2775);

  DisStatus get disStatus => _disStatus;

  set disStatus(DisStatus value) {
    _disStatus = value;
    notifyListeners();
  }

  getDisStatusList() {

    setBusy(true);

    _fetchDisStatusUseCase.execute().then((event) {
      if(event.data!=null && event.data!.male!=null) {
        disStatus = event.data!;
      }
      setBusy(false);

    }).catchError((e) {
      setBusy(false);
    });
  }

}