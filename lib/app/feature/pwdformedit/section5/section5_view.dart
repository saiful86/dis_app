import 'package:dis_mobile/app/feature/pwdformedit/section5/section5_mobile_view.dart';
import 'package:dis_mobile/app/helpers/enums.dart';
import 'package:dis_mobile/app/helpers/shared_preference.dart';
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

class EditFormSection5View extends BasePage<EditFormSection5VM> {

  @override
  _EditFormSection5ViewState createState() => _EditFormSection5ViewState();

}

class _EditFormSection5ViewState extends BaseStatefulPage<EditFormSection5VM, EditFormSection5View> {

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
          icon: Icon(Icons.close),
          onPressed: () {
            getViewModel().close();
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
  void onModelReady(EditFormSection5VM model) {
    super.onModelReady(model);

    model.ktpAddressState.listen((value) async {

      if (value.isSuccess) {

        if(value.actionType == ActionType.ShowCameraOption){

          showCameraOptions();

        } else if (value.actionType==ActionType.ShowSuccessMessage) {

          showSnackBar(value.message!, value.isSuccess);

        }else if (value.actionType==ActionType.Close) {

          close();

        }else{

          gotoDoctorVerifyListPage();

          showSnackBar(value.message!, value.isSuccess);
        }

        return;
      }

      showSnackBar(value.message!,value.isSuccess);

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
          maxWidth: 230,
          maxHeight: 230,
          imageQuality: 60);

      CroppedFile? croppedFile = await ImageCropper().cropImage(
          sourcePath: file!.path,
          compressQuality: 60,
          maxWidth: 230,
          maxHeight: 230,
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

      getViewModel().imagePath = croppedFile!.path;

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
          sourcePath: file!.path,
          compressQuality: 60,
          maxWidth: 230,
          maxHeight: 230,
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

      getViewModel().imagePath = croppedFile!.path;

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
    return EditFormSection5MobileView();
  }

  @override
  EditFormSection5VM initViewModel() {
    return EditFormSection5VM(Provider.of(context),Provider.of(context), UserPreferences());
  }

  void gotoDoctorVerifyListPage() {

    User _user = Provider.of<UserProvider>(context,listen: false).user ;
    _user.redirect = true;

    if(getViewModel().apiSaveOfficePwdData.isPrintedEditRecord!) {
      Navigator.pushNamedAndRemoveUntil(
          context, RoutePaths.PrintedEditRecords, (r) => false);
    }else{
      Navigator.pushNamedAndRemoveUntil(
          context, RoutePaths.EditRecords, (r) => false);
    }
  }

  void close(){

    User _user = Provider.of<UserProvider>(context,listen: false).user ;
    _user.redirect = true;

    if(getViewModel().apiSaveOfficePwdData.isPrintedEditRecord!) {
      Navigator.pushNamedAndRemoveUntil(
          context, RoutePaths.PrintedEditRecords, (r) => false);
    }else{
      Navigator.pushNamedAndRemoveUntil(
          context, RoutePaths.EditRecords, (r) => false);
    }
  }


}
