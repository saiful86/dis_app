import 'package:dis_mobile/app/feature/profile/user_profile_mobile_view.dart';
import 'package:dis_mobile/app/feature/profile/user_profile_vm.dart';
import 'package:dis_mobile/app/helpers/enums.dart';
import 'package:dis_mobile/app/provider/user_provider.dart';
import 'package:dis_mobile/app/routes/route_paths.dart';
import 'package:flutter/material.dart';
import 'package:dis_mobile/app/base/base_page.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'dart:io';

class UserProfileView extends BasePage<UserProfileVM> {
  @override
  _UserProfileViewState createState() => _UserProfileViewState();
}

class _UserProfileViewState extends BaseStatefulPage<UserProfileVM, UserProfileView> {
  @override
  PreferredSizeWidget buildAppbar() {
    return AppBar(
      iconTheme: IconThemeData(
        color: Colors.white, //change your color here
      ),
      backgroundColor: AppColors.appBarColor,
      centerTitle: true,
      title: Text(
        'Profile',
        style: TextStyle(
          fontFamily: 'Barlow',
          color: AppColors.white,
          fontSize: 18,
          fontWeight: FontWeight.w500,
          fontStyle: FontStyle.normal,
        ),
      ),
      elevation: 0,
    );
  }

  @override
  void onModelReady(UserProfileVM model) {
    super.onModelReady(model);

    model.getUserProfile();

    model.profileDataState.listen((value) {
      if (value.isSuccess) {

        if(value.actionType == ActionType.Logout){

          Navigator.pushNamedAndRemoveUntil(context, RoutePaths.SignIn, (r) => false);

        }if(value.actionType == ActionType.ShowCameraOption){

          showCameraOptions();

        }else if(value.actionType == ActionType.ShowCameraOptionForSignature){

          showCameraOptionsForSignature();

        }else if(value.actionType == ActionType.ShowSuccessMessage){

          showSnackBar(value.message??'',true);

        }else if(value.actionType == ActionType.SaveData){

          Provider.of<UserProvider>(context,listen: false).setUser(value.data!);

        }else{
          showSnackBar(value.message??"",false);
        }

        return;

      }else {
        showSnackBar(value.message??"",false);
        return;
      }

    });
  }

  @override
  Widget buildMobilePortrait(BuildContext context) {
    return UserProfileMobileView();
  }

  @override
  UserProfileVM initViewModel() {
    return UserProfileVM(Provider.of<UserProvider>(context).user,Provider.of(context));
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

      getViewModel().uploadPhoto(croppedFile?.path??"");

    } on Exception catch (e){
      showSnackBar(e.toString(),false);
    }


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

     // getViewModel().imagePath = croppedFile.path;

      getViewModel().uploadPhoto(croppedFile?.path??"");

    } on Exception catch (e){
      showSnackBar(e.toString(),false);
    }

  }

  /////signatureImage Upload ////////

  void showCameraOptionsForSignature(){
    showModalBottomSheet(
        context: context,
        builder: (context) {
          return Container(
              height: 150,
              child: Column(children: <Widget>[
                ListTile(
                    onTap: () {
                      Navigator.pop(context);
                      showCameraForSignature();
                    },
                    leading: Icon(Icons.photo_camera),
                    title: Text("Take a picture from camera")
                ),
                ListTile(
                    onTap: () {
                      Navigator.pop(context);
                      showPhotoLibraryForSignature();
                    },
                    leading: Icon(Icons.photo_library),
                    title: Text("Choose from photo library")
                )
              ])
          );
        }
    );
  }

  void showPhotoLibraryForSignature() async {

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

      getViewModel().uploadSignature(croppedFile?.path??"");

    } on Exception catch (e){
      showSnackBar(e.toString(),false);
    }


  }

  void showCameraForSignature() async {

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

      // getViewModel().imagePath = croppedFile.path;

      getViewModel().uploadSignature(croppedFile?.path??"");

    } on Exception catch (e){
      showSnackBar(e.toString(),false);
    }

  }

  void showSnackBar(String message, bool isSuccess ) {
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

}
