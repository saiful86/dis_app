
import 'package:dis_mobile/data/model/pwd_record_for_recommendation.dart';
import 'package:dis_mobile/domain/model/common_response.dart';
import 'package:dis_mobile/domain/utils/resource.dart';

abstract class RecordRecommendationRepository {

  Future<Resource<PwdRecordForRecommendation>> getPwdRecommendationRecord(Map<String,dynamic> requestBody);

  Future<Resource<CommonResponse>> savePwdRecommendationRecord(Map<String,dynamic> requestBody);

 // Future<Resource<PwdData>> getPwdDataByFormId(Map<String,dynamic> requestBody);

}
