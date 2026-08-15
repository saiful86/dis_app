import 'package:dis_mobile/app/helpers/enums.dart';
import 'package:dis_mobile/app/routes/route_paths.dart';
import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:dis_mobile/app/base/base_page.dart';
import 'package:dis_mobile/app/theme/theme.dart';
import 'package:dis_mobile/generated/l10n.dart';
import 'section3_mobile_view.dart';
import 'section3data_vm.dart';
import 'dart:io';

class EditSection3DataView extends BasePage<EditSection3DataVM> {

  @override
  _EditSection3DataViewState createState() => _EditSection3DataViewState();
}

class _EditSection3DataViewState
    extends BaseStatefulPage<EditSection3DataVM, EditSection3DataView> {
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
          icon: Icon(Icons.arrow_forward),
          onPressed: () {
            getViewModel().submit(S.of(context));
          },
        ),
      ],
      centerTitle: true,
      title: Text(
        'সেকশন-৩',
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
  void onModelReady(EditSection3DataVM model) {
    super.onModelReady(model);

    model.ktpAddressState.listen((value) async {

      if (value.isSuccess) {

        if(value.actionType == ActionType.ShowCameraOption){

          showCameraOptions();

        }else{

          goToSection4();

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

  void showSnackBar(String message, bool isSuccess) {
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
    return EditSection3DataMobileView();
  }

  @override
  EditSection3DataVM initViewModel() {
    return EditSection3DataVM(Provider.of(context), Provider.of(context));
  }

  void goToSection4() {
    /*if(getViewModel().user.id!=null && getViewModel().user.name!=null && getViewModel().user.name.isNotEmpty){
      Navigator.pushReplacementNamed(context, RoutePaths.NaveHome);
    }else{
      Navigator.pushReplacementNamed(context, RoutePaths.Home);
    }*/

    Navigator.pushNamed(context, RoutePaths.EditSection4Data);
  }

}
