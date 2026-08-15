
import '../network/entity/dis_status.dart';

class DisStatus {

   int? male ;
   int? female;
   int? thirdGender;
   int? total;

   List<DisStatusEntity> userEntities = [
     DisStatusEntity(gender: "পুরুষ", autism:47158,physicalDisability:956380,longtermmentalillnessDisability:65304,visualDisability:233470,vocalDisability:104471, intellectualDisability:118145,hearingDisability:61228,hearingandVisualDisability:7040,cerebralPalsy:67967, multipleDisability:134478,downSyndrome:3269,others: 10396,totalNo: 1809306),
     DisStatusEntity(gender: "মহিলা",autism:29761,physicalDisability:535186,longtermmentalillnessDisability:43799,visualDisability:170675,vocalDisability:77200, intellectualDisability:86690,hearingDisability:51179,hearingandVisualDisability:5720,cerebralPalsy:43520, multipleDisability:97302,downSyndrome:2611,others: 7310,totalNo: 1150953),
     DisStatusEntity(gender: "হিজড়া",autism:53,physicalDisability:1309,longtermmentalillnessDisability:90,visualDisability:124,vocalDisability:103, intellectualDisability:240,hearingDisability:63,hearingandVisualDisability:5,cerebralPalsy:30, multipleDisability:127,downSyndrome:8,others: 623,totalNo: 2775),
     DisStatusEntity(gender: "মোট",autism:76972,physicalDisability:1492875,longtermmentalillnessDisability:109193,visualDisability:404269,vocalDisability:181774, intellectualDisability:205075,hearingDisability:112470,hearingandVisualDisability:12765,cerebralPalsy:30, multipleDisability:111517,downSyndrome:231907,others: 18329,totalNo: 2963034),
   ];


  DisStatus({this.male = 0, this.female = 0, this.thirdGender = 0, this.total = 0});

  int totalNo (){
    return male! + female! + thirdGender!;
  }

}