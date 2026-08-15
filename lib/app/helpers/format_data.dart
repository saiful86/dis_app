import 'package:intl/intl.dart';

class DataFormat{

  static String arrayToString(List<String> list){
    String data = '';
    list.forEach((element) {
      if(data.isEmpty){
        data = '$element';
      }else{
        data = '$data,$element';
      }
    });
    return data;
  }


  static String convertEngToBngDigit(String engData){
    return  engData.toString().replaceAll("0","০").replaceAll("1","১").replaceAll("2","২").replaceAll("3","৩").replaceAll("4","৪").replaceAll("5","৫").replaceAll("6","৬").replaceAll("7","৭").replaceAll("8","৮").replaceAll("9","৯");
  }

  static String convertBngToEngDigit(String engData){
    return  engData.toString().replaceAll("০","0").replaceAll("১","1").replaceAll("২","2").replaceAll("৩","3").replaceAll("৪","4").replaceAll("৫","5").replaceAll("৬","6").replaceAll("৭","7").replaceAll("৮","8").replaceAll("৯","9");
  }

  static String convertDigit(String value, String format/* bn, en*/){
    return NumberFormat("##,##,##,###", format).format(value);
  }
}