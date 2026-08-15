
import 'package:dis_mobile/data/model/pwd_record_for_forwarded.dart';
import 'package:dis_mobile/domain/model/common_response.dart';
import 'package:dis_mobile/domain/utils/resource.dart';

abstract class RecordForwardedRepository {

  Future<Resource<PwdRecordForForwarded>> getPwdForwardedRecord(Map<String,dynamic> requestBody);

  Future<Resource<CommonResponse>> savePwdForwardedRecord(Map<String,dynamic> requestBody);

}
