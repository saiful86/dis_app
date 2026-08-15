
import 'package:dis_mobile/data/model/approved_pwd_record_data.dart';
import 'package:dis_mobile/domain/utils/resource.dart';

abstract class ApprovedRecordRepository {

  Future<Resource<ApprovedPwdRecord>> getApprovedPwdRecord(Map<String,dynamic> requestBody);

}
