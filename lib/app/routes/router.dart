import 'package:dis_mobile/app/feature/approvedpwddata/records/records_view.dart';
import 'package:dis_mobile/app/feature/doctorverify/pwdform/intro/introdata_view.dart';
import 'package:dis_mobile/app/feature/doctorverify/pwdform/section1/section1_view.dart';
import 'package:dis_mobile/app/feature/doctorverify/pwdform/section2/section2_view.dart';
import 'package:dis_mobile/app/feature/doctorverify/pwdform/section3/section3_view.dart';
import 'package:dis_mobile/app/feature/doctorverify/pwdform/section4/section4_view.dart';
import 'package:dis_mobile/app/feature/doctorverify/pwdform/section5/section5_view.dart';
import 'package:dis_mobile/app/feature/doctorverify/records/records_view.dart';
import 'package:dis_mobile/app/feature/forward/records/records_view.dart';
import 'package:dis_mobile/app/feature/home/notlogedin/home_view.dart';
import 'package:dis_mobile/app/feature/idcardprint/idcard_print_view.dart';
import 'package:dis_mobile/app/feature/home/logedin/auth_home_screen.dart';
import 'package:dis_mobile/app/feature/officeuser/office_user_view.dart';
import 'package:dis_mobile/app/feature/profile/user_profile_view.dart';
import 'package:dis_mobile/app/feature/pwdform/section2/section2_view.dart';
import 'package:dis_mobile/app/feature/pwdform/section3/section3_view.dart';
import 'package:dis_mobile/app/feature/pwdformedit/intro/introdata_view.dart';
import 'package:dis_mobile/app/feature/pwdformedit/records/records_view.dart';
import 'package:dis_mobile/app/feature/pwdformedit/section1/section1_view.dart';
import 'package:dis_mobile/app/feature/pwdformedit/section2/section2_view.dart';
import 'package:dis_mobile/app/feature/pwdformedit/section3/section3_view.dart';
import 'package:dis_mobile/app/feature/pwdformedit/section4/section4_view.dart';
import 'package:dis_mobile/app/feature/pwdformedit/section5/section5_view.dart';
import 'package:dis_mobile/app/feature/pwdformeditprinted/records/records_view.dart';
import 'package:dis_mobile/app/feature/pwdverify/pwd_information_view.dart';
import 'package:dis_mobile/app/feature/recordrecommend/records/records_view.dart';
import 'package:dis_mobile/app/feature/signin/signin_view.dart';
import 'package:dis_mobile/data/model/user.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:dis_mobile/app/feature/pwdform/section1/section1_view.dart';
import 'package:dis_mobile/app/feature/pwdform/intro/introdata_view.dart';
import 'package:dis_mobile/app/feature/reviewdata/ktpaddressdata_view.dart';
import 'package:dis_mobile/app/feature/splash/splashview.dart';
import 'package:dis_mobile/app/routes/route_paths.dart';
import '../feature/officecontact/office_contact_view.dart';
import '../feature/recordrecommend/pwdform/intro/introdata_view.dart';
import '../feature/recordrecommend/pwdform/section1/section1_view.dart';
import '../feature/recordrecommend/pwdform/section2/section2_view.dart';
import '../feature/recordrecommend/pwdform/section3/section3_view.dart';
import '../feature/recordrecommend/pwdform/section4/section4_view.dart';
import '../feature/recordrecommend/pwdform/section5/section5_view.dart';
import '../feature/verifyotp/verify_otp_view.dart';
import '../model/pwd_data.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RoutePaths.Splash:
        return MaterialPageRoute(
          builder: (context) => SplashView(),
          settings: RouteSettings(name: RoutePaths.Splash),
        );

      case RoutePaths.Home:
        return MaterialPageRoute(
          builder: (context) => HomeView(),
          settings: RouteSettings(name: RoutePaths.Home),
        );

      case RoutePaths.NaveHome:
        return MaterialPageRoute(
          builder: (context) => AuthHomeScreen(),
          settings: RouteSettings(name: RoutePaths.NaveHome),
        );

      case RoutePaths.SignIn:
        return MaterialPageRoute(
          builder: (context) => SignInView(),
          settings: RouteSettings(name: RoutePaths.SignIn),
        );

      case RoutePaths.IntroData:
        return MaterialPageRoute(
          builder: (context) => IntroDataView(),
          settings: RouteSettings(name: RoutePaths.IntroData),
        );

      case RoutePaths.Section1Data:
        return MaterialPageRoute(
          //builder: (context) => Section1DataView(settings.arguments),
          builder: (context) => Section1DataView(),
          settings: RouteSettings(name: RoutePaths.Section1Data),
        );

      case RoutePaths.Section2Data:
        return MaterialPageRoute(
          //builder: (context) => Section2DataView(settings.arguments),
          builder: (context) => Section2DataView(),
          settings: RouteSettings(name: RoutePaths.Section2Data),
        );

      case RoutePaths.Section3Data:
        return MaterialPageRoute(
          //builder: (context) => Section3DataView(settings.arguments),
          builder: (context) => Section3DataView(),
          settings: RouteSettings(name: RoutePaths.Section3Data),
        );

      case RoutePaths.EditRecords:
        return MaterialPageRoute(
          builder: (context) => EditRecordsView(),
          settings: RouteSettings(name: RoutePaths.EditRecords),
        );

      case RoutePaths.PrintedEditRecords:
        return MaterialPageRoute(
          builder: (context) => PrintedEditRecordsView(),
          settings: RouteSettings(name: RoutePaths.PrintedEditRecords),
        );

      case RoutePaths.EditIntroData:
        return MaterialPageRoute(
          builder: (context) => EditIntroDataView(),
          settings: RouteSettings(name: RoutePaths.EditIntroData),
        );

      case RoutePaths.EditSection1Data:
        return MaterialPageRoute(
          //builder: (context) => Section1DataView(settings.arguments),
          builder: (context) => EditSection1DataView(),
          settings: RouteSettings(name: RoutePaths.EditSection1Data),
        );

      case RoutePaths.EditSection2Data:
        return MaterialPageRoute(
          //builder: (context) => Section2DataView(settings.arguments),
          builder: (context) => EditSection2DataView(),
          settings: RouteSettings(name: RoutePaths.EditSection2Data),
        );

      case RoutePaths.EditSection3Data:
        return MaterialPageRoute(
          //builder: (context) => Section3DataView(settings.arguments),
          builder: (context) => EditSection3DataView(),
          settings: RouteSettings(name: RoutePaths.EditSection3Data),
        );

      case RoutePaths.EditSection4Data:
        return MaterialPageRoute(
          //builder: (context) => Section3DataView(settings.arguments),
          builder: (context) => EditSection4View(),
          settings: RouteSettings(name: RoutePaths.EditSection4Data),
        );

      case RoutePaths.EditSection5Data:
        return MaterialPageRoute(
          //builder: (context) => Section3DataView(settings.arguments),
          builder: (context) => EditFormSection5View(),
          settings: RouteSettings(name: RoutePaths.EditSection5Data),
        );

      case RoutePaths.ReviewData:
        return CupertinoPageRoute(
          builder: (context) => ReviewDataView(settings.arguments as ReviewDataViewParams),
          settings: RouteSettings(name: RoutePaths.ReviewData),
        );

      case RoutePaths.DoctorVerifyRecords:
        return CupertinoPageRoute(
          builder: (context) => RecordsView(),
          settings: RouteSettings(name: RoutePaths.DoctorVerifyRecords),
        );

      case RoutePaths.RecommendationRecords:
        return CupertinoPageRoute(
          builder: (context) => RRecordsView(),
          settings: RouteSettings(name: RoutePaths.RecommendationRecords),
        );
      case RoutePaths.RecommendationFormIntro:
        return CupertinoPageRoute(
          builder: (context) => RecomFormIntroView(settings.arguments as PwdData),
          settings: RouteSettings(name: RoutePaths.RecommendationFormIntro),
        );

      case RoutePaths.RecommendationFormSection1:
        return CupertinoPageRoute(
          builder: (context) => RecomFormSection1View(settings.arguments as PwdData),
          settings: RouteSettings(name: RoutePaths.RecommendationFormSection1),
        );

      case RoutePaths.RecommendationFormSection2:
        return CupertinoPageRoute(
          builder: (context) => RecomFormSection2View(settings.arguments as PwdData),
          settings: RouteSettings(name: RoutePaths.RecommendationFormSection2),
        );

      case RoutePaths.RecommendationFormSection3:
        return CupertinoPageRoute(
          builder: (context) => RecomFormSection3View(settings.arguments as PwdData),
          settings: RouteSettings(name: RoutePaths.RecommendationFormSection3),
        );

      case RoutePaths.RecommendationFormSection4:
        return CupertinoPageRoute(
          builder: (context) => RecomFormSection4View(settings.arguments as PwdData),
          settings: RouteSettings(name: RoutePaths.RecommendationFormSection4),
        );

      case RoutePaths.RecommendationFormSection5:
        return CupertinoPageRoute(
          builder: (context) => RecomFormSection5View(settings.arguments as PwdData),
          settings: RouteSettings(name: RoutePaths.RecommendationFormSection5),
        );

      case RoutePaths.ForwardedRecords:
        return CupertinoPageRoute(
          builder: (context) => FRecordsView(),
          settings: RouteSettings(name: RoutePaths.ForwardedRecords),
        );
      case RoutePaths.DoctorVerifyFormIntro:
        return CupertinoPageRoute(
          builder: (context) => DoctorVerifyFormIntroView(settings.arguments as PwdData),
          settings: RouteSettings(name: RoutePaths.DoctorVerifyFormIntro),
        );

      case RoutePaths.DoctorVerifyFormSection1:
        return CupertinoPageRoute(
          builder: (context) => DoctorVerifyFormSection1View(settings.arguments as PwdData),
          settings: RouteSettings(name: RoutePaths.DoctorVerifyFormSection1),
        );

      case RoutePaths.DoctorVerifyFormSection2:
        return CupertinoPageRoute(
          builder: (context) => DoctorVerifyFormSection2View(settings.arguments as PwdData),
          settings: RouteSettings(name: RoutePaths.DoctorVerifyFormSection2),
        );

      case RoutePaths.DoctorVerifyFormSection3:
        return CupertinoPageRoute(
          builder: (context) => DoctorVerifyFormSection3View(settings.arguments as PwdData),
          settings: RouteSettings(name: RoutePaths.DoctorVerifyFormSection3),
        );

      case RoutePaths.DoctorVerifyFormSection4:
        return CupertinoPageRoute(
          builder: (context) => DoctorVerifyFormSection4View(settings.arguments as PwdData),
          settings: RouteSettings(name: RoutePaths.DoctorVerifyFormSection4),
        );

      case RoutePaths.DoctorVerifyFormSection5:
        return CupertinoPageRoute(
          builder: (context) => DoctorVerifyFormSection5View(settings.arguments as PwdData),
          settings: RouteSettings(name: RoutePaths.DoctorVerifyFormSection5),
        );

      case RoutePaths.ApprovedRecords:
        return CupertinoPageRoute(
          builder: (context) => ApprovedRecordsView(),
          settings: RouteSettings(name: RoutePaths.ApprovedRecords),
        );

      case RoutePaths.IdCard:
        return CupertinoPageRoute(
          builder: (context) => IDCardPrintView(),
          settings: RouteSettings(name: RoutePaths.IdCard),
        );

      case RoutePaths.UserProfile:
        return CupertinoPageRoute(
          builder: (context) => UserProfileView(),
          settings: RouteSettings(name: RoutePaths.UserProfile),
        );

        case RoutePaths.OfficeUser:
        return CupertinoPageRoute(
          builder: (context) => OfficeUserView(),
          settings: RouteSettings(name: RoutePaths.OfficeUser),
        );

      case RoutePaths.pwdInfo:
        return CupertinoPageRoute(
          builder: (context) => PwdInformationView(),
          settings: RouteSettings(name: RoutePaths.pwdInfo),
        );
      case RoutePaths.OfficeContact:
        return CupertinoPageRoute(
          builder: (context) => OfficeContactView(),
          settings: RouteSettings(name: RoutePaths.OfficeContact),
        );
      case RoutePaths.VerifyOtp:
        return CupertinoPageRoute(
          builder: (context) => VerifyOtpView(settings.arguments as User),
          settings: RouteSettings(name: RoutePaths.VerifyOtp),
        );
      default:
        return MaterialPageRoute(
          builder: (context) => Container(),
        );
    }
  }
}
