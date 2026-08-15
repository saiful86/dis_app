import 'package:dis_mobile/data/network/request/doctor_approval_request.dart';
import 'package:dis_mobile/domain/model/common_response.dart';
import 'package:dis_mobile/domain/repository/doctor/doctor_verify_respository.dart';
import 'package:dis_mobile/domain/usecase/baseusecase.dart';
import 'package:dis_mobile/domain/utils/resource.dart';

class SaveDoctorVerifyPWDDataUseCase extends BaseUseCase {
  final DoctorVerifyRepository _repository;

  SaveDoctorVerifyPWDDataUseCase(this._repository);

  @override
  Future<Resource<CommonResponse>> execute({ params}) {

     DoctorApprovalRequest request = params;
     print('SaveDoctorVerifyPWDDataUseCase ${request.formId}');

    return _repository.saveDoctorVerificationPwdData(request.body,request.formId );
  }

}
