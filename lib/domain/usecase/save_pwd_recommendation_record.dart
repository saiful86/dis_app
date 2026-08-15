import 'package:dis_mobile/data/model/pwd_record_for_recommendation.dart';
import 'package:dis_mobile/domain/model/common_response.dart';
import 'package:dis_mobile/domain/repository/recommendation/record_recommendation_respository.dart';
import 'package:dis_mobile/domain/usecase/baseusecase.dart';
import 'package:dis_mobile/domain/utils/resource.dart';

class SavePwdRecommendationRecordUseCase extends BaseUseCase {

  final RecordRecommendationRepository _repository;

  SavePwdRecommendationRecordUseCase(this._repository);

  @override
  Future<Resource<CommonResponse>> execute({params}) {
    return _repository.savePwdRecommendationRecord(params);
  }

}
