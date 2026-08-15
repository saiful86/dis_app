import 'package:intl/intl.dart';

class DateTimeHelper {

  static String convertDateTimeToCustomFormatDate(DateTime dateTime) {
    DateFormat calendarFormat = DateFormat('dd-MM-yyyy');
    return calendarFormat.format(dateTime);
  }

  static String convertDate(String strDate, String strInputFormat, String strOutputFormat) {
    DateFormat inputFormat = DateFormat(strInputFormat);
    DateFormat outFormat = DateFormat(strOutputFormat);

    DateTime dateTime = inputFormat.parse(strDate);

    return outFormat.format(dateTime);
  }

}
