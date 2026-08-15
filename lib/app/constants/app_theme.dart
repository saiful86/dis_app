enum AppTheme {
  primary,

  /// Maximum-contrast variant for users with low vision.
  ///
  /// Raises text and border contrast well past the 4.5:1 minimum and thickens
  /// input borders, for people who can read the app only with strong contrast.
  highContrast,
}

class Constants{
  Constants._();

  static const double AppVersionCode = 127;
  static const String AppVersionName = "1.27";
  static const String BASE_URL = "http://43.229.15.162/api"; /* Update api_service.dart*/
  static const String APP_KEY = "RGlzTW9iQXBpVXNlcjIwMjYwMQ=="; /* Update api_service.dart*/
  static const String APP_TOKEN= "Basic ZGlzbW9iYXBpdXNlcjpEaXNNb2IjMjAyNjAxQA=="; /* Update api_service.dart*/

  static const double padding =20;
  static const double avatarRadius =45;
}
