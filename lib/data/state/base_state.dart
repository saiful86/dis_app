import 'package:dis_mobile/app/helpers/enums.dart';

class BaseState<T> {
  final String? message;
  final bool isSuccess;
  final T? data;
  final ActionType actionType;

  BaseState({
    this.message = "",
    this.isSuccess = false,
    this.data,
    this.actionType = ActionType.NoAction
  });
}
