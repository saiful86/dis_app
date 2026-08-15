import 'package:dis_mobile/app/feature/doctorverify/pwdform/section5/section5_mobile_view.dart';
import 'package:dis_mobile/app/helpers/enums.dart';
import 'package:dis_mobile/app/helpers/shared_preference.dart';
import 'package:dis_mobile/app/model/pwd_data.dart';
import 'package:dis_mobile/app/provider/user_provider.dart';
import 'package:dis_mobile/app/routes/route_paths.dart';
import 'package:dis_mobile/data/model/user.dart';
import 'package:flutter/material.dart';
import 'package:dis_mobile/app/base/base_page.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'section5data_vm.dart';
import 'dart:io';

class DoctorVerifyFormSection5View extends BasePage<DoctorVerifyFormSection5VM> {

  final PwdData _pwdData;

  DoctorVerifyFormSection5View(this._pwdData);

  @override
  _DoctorVerifyFormSection5ViewState createState() => _DoctorVerifyFormSection5ViewState();
}

class _DoctorVerifyFormSection5ViewState
    extends BaseStatefulPage<DoctorVerifyFormSection5VM, DoctorVerifyFormSection5View> {

  @override
  PreferredSizeWidget buildAppbar() {

    return AppBar(
      iconTheme: IconThemeData(
        color: Colors.white, //change your color here
      ),
      leading: new IconButton(
        iconSize: 22,
        icon: new Icon(Icons.arrow_back),
        onPressed: () => Navigator.of(context).pop(),
      ),
      backgroundColor: AppColors.appBarColor,
      actions: <Widget>[
        IconButton(
          iconSize: 22,
          icon: Icon(Icons.close_rounded),
          onPressed: () {
            getViewModel()!.close();
          },
        ),
      ],
      centerTitle: true,
      title: Text(
        'সেকশন-৫',
        style: TextStyle(
          fontFamily: 'Barlow',
          color: AppColors.white,
          fontSize: 20,
          fontWeight: FontWeight.w500,
          fontStyle: FontStyle.normal,
        ),
      ),
      elevation: 0,
    );
  }

  @override
  void onModelReady(DoctorVerifyFormSection5VM model) {
    super.onModelReady(model);

    model.section5DataState?.listen((value) async {

      if (value.isSuccess) {

        if(value.actionType == ActionType.ShowCameraOption){

          showCameraOptions();

        }else if (value.actionType==ActionType.ShowSuccessMessage) {

          showSnackBar(value.message??"", value.isSuccess);

        }else if (value.actionType==ActionType.Close) {

          close();

        }else{

          gotoDoctorVerifyListPage();

          showSnackBar(value.message??"", value.isSuccess);
        }

        return;
      }

      showSnackBar(value.message??"",value.isSuccess);

      print("onModelReady on section 3");

    });

  }

  void showCameraOptions(){
    showModalBottomSheet(
        context: context,
        builder: (context) {
          return Container(
              height: 150,
              child: Column(children: <Widget>[
                ListTile(
                    onTap: () {
                      Navigator.pop(context);
                      showCamera();
                    },
                    leading: Icon(Icons.photo_camera),
                    title: Text("Take a picture from camera")
                ),
                ListTile(
                    onTap: () {
                      Navigator.pop(context);
                      showPhotoLibrary();
                    },
                    leading: Icon(Icons.photo_library),
                    title: Text("Choose from photo library")
                )
              ])
          );
        }
    );
  }

  void showPhotoLibrary() async {

    print('_showPhotoLibrary');

    try {

      final file = await ImagePicker().pickImage(source: ImageSource.gallery,
          maxWidth: 300,
          maxHeight: 300,
          imageQuality: 70);

      CroppedFile? croppedFile = await ImageCropper().cropImage(
          sourcePath: file!.path??"",
          compressQuality: 70,
          maxWidth: 300,
          maxHeight: 300,
          compressFormat: ImageCompressFormat.jpg,
          /*aspectRatioPresets: [
          CropAspectRatioPreset.square,
          CropAspectRatioPreset.ratio3x2,
          CropAspectRatioPreset.original,
          CropAspectRatioPreset.ratio4x3,
          CropAspectRatioPreset.ratio16x9
        ],*/
          uiSettings: [
            AndroidUiSettings(
                toolbarTitle: 'DIS Image Cropper',
                toolbarColor: Colors.blue,
                toolbarWidgetColor: Colors.white,
                initAspectRatio: CropAspectRatioPreset.original,
                lockAspectRatio: false),
            IOSUiSettings(
              minimumAspectRatio: 1.0,
            )
          ],
      );

      getViewModel()?.imagePath = croppedFile?.path??"";

    } on Exception catch (e){
      showSnackBar(e.toString(),false);
    }

    //getViewModel().uploadPhoto(croppedFile);

  }

  void showCamera() async {

    try {

      final file = await ImagePicker().pickImage(source: ImageSource.camera,
          maxWidth: 230,
          maxHeight: 230,
          imageQuality: 60);

      CroppedFile? croppedFile = await ImageCropper().cropImage(
          sourcePath: file?.path??"",
          compressQuality: 70,
          maxWidth: 300,
          maxHeight: 300,
          compressFormat: ImageCompressFormat.jpg,
          /*aspectRatioPresets: [
          CropAspectRatioPreset.square,
          CropAspectRatioPreset.ratio3x2,
          CropAspectRatioPreset.original,
          CropAspectRatioPreset.ratio4x3,
          CropAspectRatioPreset.ratio16x9
        ],*/
        uiSettings: [
          AndroidUiSettings(
              toolbarTitle: 'DIS Image Cropper',
              toolbarColor: Colors.blue,
              toolbarWidgetColor: Colors.white,
              initAspectRatio: CropAspectRatioPreset.original,
              lockAspectRatio: false),
          IOSUiSettings(
            minimumAspectRatio: 1.0,
          )
        ],
      );

      getViewModel()?.imagePath = croppedFile?.path??"";

    } on Exception catch (e){
      showSnackBar(e.toString(),false);
    }

  }

  showSnackBar(String message, bool isSuccess) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      backgroundColor: isSuccess?AppColors.greenDark:AppColors.red,
      content: Row(
        children: [
          Flexible(
            child:  Text(
              message,
              style: TextStyle(color: AppColors.white),
            ),
          ),
        ],
      ),
    ));
  }

  @override
  Widget buildMobilePortrait(BuildContext context) {
    return DoctorVerifyFormSection5MobileView();
  }

  @override
  DoctorVerifyFormSection5VM initViewModel() {
    return DoctorVerifyFormSection5VM(widget._pwdData,Provider.of(context),Provider.of(context),
        UserPreferences(),Provider.of<UserProvider>(context,listen: false).user
    );
  }

  void gotoDoctorVerifyListPage() {

    User _user = Provider.of<UserProvider>(context,listen: false).user;
    _user.redirect = true;

    Navigator.pushNamedAndRemoveUntil(context, RoutePaths.DoctorVerifyRecords, (r) => false);

  /* // Navigator.pushReplacementNamed(context, RoutePaths.DoctorVerifyRecords);
    //Navigator.pushNamedAndRemoveUntil(context, RoutePaths.DoctorVerifyRecords, (r) => false);
    //Navigator.popUntil(context, ModalRoute.withName(RoutePaths.DoctorVerifyRecords));
    //Navigator.pushNamedAndRemoveUntil(context, RoutePaths.NaveHome, (r) => false);*/

  }

  void close(){
    print('Route Path ${widget._pwdData.routePath}');

    if(widget._pwdData.routePath!=null && widget._pwdData.routePath!.isNotEmpty) {
      User _user = Provider
          .of<UserProvider>(context, listen: false)
          .user;
      _user.redirect = true;

      Navigator.pushNamedAndRemoveUntil(
          context, widget._pwdData.routePath??'', (r) => false);
    }

    //Navigator.popUntil(context, ModalRoute.withName(RoutePaths.ApprovedRecords));
  }


}
