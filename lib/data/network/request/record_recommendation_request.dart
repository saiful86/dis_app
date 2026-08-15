
// no need this
class RequestRecommendationRequest {

  final String formId;
  final Map<String,dynamic> reqBody;

  RequestRecommendationRequest(this.formId, this.reqBody);

}

enum CaseIndex {
  GetRecommendRecord,
  RecommendTheRecord,
}