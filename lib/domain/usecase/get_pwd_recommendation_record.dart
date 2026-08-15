import 'package:dis_mobile/data/model/pwd_record_for_recommendation.dart';
import 'package:dis_mobile/domain/repository/recommendation/record_recommendation_respository.dart';
import 'package:dis_mobile/domain/usecase/baseusecase.dart';
import 'package:dis_mobile/domain/utils/resource.dart';

class GetPwdRecommendationRecordUseCase extends BaseUseCase {

  final RecordRecommendationRepository _repository;

  GetPwdRecommendationRecordUseCase(this._repository);

  @override
  Future<Resource<PwdRecordForRecommendation>> execute({params}) {
    return _repository.getPwdRecommendationRecord(params);
  }

}
