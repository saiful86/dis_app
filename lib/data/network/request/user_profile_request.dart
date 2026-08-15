
class UserProfileRequest {

  final int? userId;
  final String? actionType;
  final Map<String,dynamic>? reqBody;

  UserProfileRequest({this.userId=0, this.actionType="", this.reqBody});

}
