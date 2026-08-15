
class DisabilityDataRequest {

  final String? requestDataType;
  final bool? hasParentCode;

  DisabilityDataRequest({
    this.requestDataType = "",
    this.hasParentCode = false});


  @override
  String toString() {
    return 'DisabilityDataRequest{requestDataType: $requestDataType, hasParentCode: $hasParentCode}';
  }

}