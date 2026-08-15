import 'package:dis_mobile/data/model/user.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserPreferences {

  Future<bool> setRememberUserCredential(bool value)  async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool("remember_user",value);
    return prefs.commit();
  }

  Future<bool> getRememberUserCredential()  async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getBool("remember_user")??false;
  }

  Future<bool> setWaitingForDoctorVerifications(int totalCount)  async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setInt('waiting_for_doctor_verify',totalCount);
    return prefs.commit();
  }

  Future<bool> setWaitingForApproval(int totalCount)  async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setInt('waiting_for_approval',totalCount);
    return prefs.commit();
  }


  Future<bool> setTotalIDCards(int totalCount)  async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setInt('total_id_cards',totalCount);
    return prefs.commit();
  }

  Future<bool> setOnlineApplications(int? totalCount)  async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setInt('online_applications',totalCount??0);
    return prefs.commit();
  }

  //CompletedRegistration
  Future<bool> setApprovedRecords(int totalCount)  async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setInt('approved_records',totalCount);
    return prefs.commit();
  }

  Future<bool> setUserDashboardData(int? awaitingDoctorVerify,int? awaitingApprove,int? completedRegi,
      int? totalIdCard,int? onlineRegistration) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setInt('waiting_for_doctor_verify',awaitingDoctorVerify??0);
    prefs.setInt('waiting_for_approval',awaitingApprove??0);
    prefs.setInt('approved_records',completedRegi??0);
    prefs.setInt('total_id_cards',totalIdCard??0);
    prefs.setInt('online_applications',onlineRegistration??0);
    return prefs.commit();
  }

  /*
  Future<bool> setTotalDoctorRecords(int totalCount)  async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setInt('TotalDoctorRecords',totalCount);
    return prefs.commit();
  }

  Future<bool> setTotalRecommendRecords(int totalCount)  async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setInt('TotalRecommendRecords',totalCount);
    return prefs.commit();
  }
  */

  Future<bool> decreaseWaitingForDoctorVerification()  async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    int? totalRecords = prefs.getInt("waiting_for_doctor_verify");
    prefs.setInt('waiting_for_doctor_verify',totalRecords??0 - 1);
    return prefs.commit();
  }

  Future<bool> decreasePendingRecommendRecords()  async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    int? totalRecords = prefs.getInt("waiting_for_approval");
    prefs.setInt('waiting_for_approval',totalRecords??0 - 1);
    return prefs.commit();
  }

  Future<bool> saveUser(User user) async {

    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setInt('userId',user.id??0);
    prefs.setString('userName',user.userName??'');
    prefs.setString('password',user.password??'');
    prefs.setInt('roleId',user.roleId??0);
    prefs.setString('roleName',user.roleName??'');
    prefs.setString('name',user.name??'');
    prefs.setString('email',user.email??'');
    prefs.setString('phone',user.phone??'');
    prefs.setString('photo',user.photo??'');

    prefs.setString('divisionCode',user.divisionCode??'');
    prefs.setString('divisionName',user.divisionName??'');
    prefs.setString('districtCode',user.districtCode??'');
    prefs.setString('districtName',user.districtName??'');
    prefs.setString('mcuType',user.mcuType??'');
    prefs.setString('mcuCode',user.mcuCode??'');
    prefs.setString('mcuName',user.mcuName??'');
    prefs.setString('umCode',user.umCode??'');
    prefs.setString('umName',user.umName??'');
    prefs.setString('umType',user.umType??'');
    prefs.setString('ucdNo',user.ucdNo??'');
    prefs.setString('ucdName',user.ucdName??'');
    prefs.setBool('remember_user',user.rememberUser??false);
    prefs.setString('token','ZGlzYXBpdXNlcjpkaXMjMTIz');

    if(user.roleName=="Doctor") {
      prefs.setString('userName',user.registrationNumEn ?? '');
      prefs.setString('name',user.doctorNameEn??'');
      prefs.setString('doctorNameEn', user.doctorNameEn ?? '');
      prefs.setString('doctorNameBn', user.doctorNameBn ?? '');
      prefs.setString('registrationNumEn', user.registrationNumEn ?? '');
      prefs.setString('registrationNumBn', user.registrationNumBn ?? '');
      prefs.setString('designation', user.designation ?? '');
      prefs.setString('workplace', user.workplace ?? '');
      prefs.setString('mobile', user.mobile ?? '');
      prefs.setString('photo',user.photoData??'');
      prefs.setString('photoData', user.photoData ?? '');
      prefs.setString('signatureData', user.signatureData ?? '');
      prefs.setBool('hasListForVarification', user.hasListForVarification ?? false);
    }

    return prefs.commit();

  }

  Future<User?> getUser ()  async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    try{
      int id = prefs.getInt("userId")??0;
      String userName = prefs.getString("userName")??'';
      String password =  prefs.getString('password')??'';
      int roleId =  prefs.getInt('roleId')??0;
      String roleName = prefs.getString('roleName')??'';
      String name = prefs.getString("name")??'';
      String email = prefs.getString("email")??'';
      String phone = prefs.getString("phone")??"";
      String photo = prefs.getString("photo")??'';

      String divisionCode = prefs.getString('divisionCode')??'';
      String divisionName = prefs.getString('divisionName')??'';
      String districtCode = prefs.getString('districtCode')??'';
      String districtName = prefs.getString('districtName')??'';
      String mcuType = prefs.getString('mcuType')??'';
      String mcuCode = prefs.getString('mcuCode')??'';
      String mcuName = prefs.getString('mcuName')??'';
      String umCode = prefs.getString('umCode')??'';
      String umName = prefs.getString('umName')??'';
      String umType = prefs.getString('umType')??'';
      String ucdNo = prefs.getString('ucdNo')??'';
      String ucdName = prefs.getString('ucdName')??'';

      String token = prefs.getString("token")??'';
      String renewalToken = prefs.getString("renewalToken")??'';

      int? doctorVerifyRecords = prefs.getInt("waiting_for_doctor_verify")??0;
      int? recommendRecords = prefs.getInt("waiting_for_approval")??0;
      int? totalIdCards = prefs.getInt("total_id_cards")??0;
      int? onlineApplications = prefs.getInt("online_applications")??0;
      int? approvedRecords = prefs.getInt("approved_records")??0;
      bool rememberUser = prefs.getBool('remember_user')??false;

      String doctorNameEn = "";
      String doctorNameBn = "";
      String registrationNumEn = "";
      String registrationNumBn = "";
      String designation = "";
      String workplace = "";
      String mobile = "";
      String photoData = "";
      String signatureData = "";
      bool hasListForVarification = false;

      if(roleName=="Doctor") {
         name = prefs.getString("name")??'';
         photo = prefs.getString("photo")??'';
         doctorNameEn = prefs.getString('doctorNameEn')??'';
         doctorNameBn =  prefs.getString('doctorNameBn')??'';
         registrationNumEn = prefs.getString('registrationNumEn')??'';
         registrationNumBn = prefs.getString('registrationNumBn')??'';
         designation = prefs.getString('designation')??'';
         workplace = prefs.getString('workplace')??'';
         mobile = prefs.getString('mobile')??'';
         photoData = prefs.getString('photoData')??'';
         signatureData =  prefs.getString('signatureData')??'';
         hasListForVarification =  prefs.getBool('hasListForVarification')??false;
      }

      return User(
        id: id,
        userName: userName,
        password: password,
        roleId: roleId,
        roleName: roleName,
        name: name,
        email: email,
        phone: phone,
        photo: photo,
        divisionCode:divisionCode,
        divisionName:divisionName,
        districtCode:districtCode,
        districtName:districtName,
        mcuType:mcuType,
        mcuCode:mcuCode,
        mcuName:mcuName,
        umCode:umCode ,
        umName:umName ,
        umType:umType ,
        ucdNo :ucdNo ,
        ucdName:ucdName,
        token:token,
        waitingForDoctorVerify: doctorVerifyRecords!=null?doctorVerifyRecords:0,
        waitingForApproved: recommendRecords!=null?recommendRecords:0,
        totalIdCards: totalIdCards!=null?totalIdCards:0,
        onlineApplications: onlineApplications!=null?onlineApplications:0,
        approvedRecords: approvedRecords!=null?approvedRecords:0,
        rememberUser: rememberUser!=null?rememberUser:false,
        doctorNameEn:doctorNameEn,
        doctorNameBn:doctorNameBn,
        registrationNumEn:registrationNumEn,
        registrationNumBn:registrationNumBn,
        designation:designation,
        workplace:workplace,
        mobile:mobile,
        photoData:photoData,
        signatureData:signatureData,
        hasListForVarification:hasListForVarification,
      );

    }catch(e){
      return null;
    }
  }

  void removeUser() async {

    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.remove('userId');
    prefs.remove('name');
    prefs.remove('userName');
    prefs.remove('email');
    prefs.remove('phone');
    prefs.remove('photo');
    prefs.remove('type');
    prefs.remove('token');
    prefs.remove('remember_user');

  }

  void removeUserWithoutRememberUser() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.remove('userId');
    prefs.remove('name');
    prefs.remove('email');
    prefs.remove('phone');
    prefs.remove('photo');
    prefs.remove('type');
    prefs.remove('token');
  }

  Future<String?> getToken() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString("token");
    return token;
  }
  Future<String> getLoginUser() async {
     SharedPreferences prefs = await SharedPreferences.getInstance();
    String userName = prefs.getString("userName")??"";
    return userName;
  }

}