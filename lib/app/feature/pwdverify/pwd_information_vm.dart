import 'dart:convert';
import 'dart:io';

import 'package:dis_mobile/app/helpers/enums.dart';
import 'package:dis_mobile/app/model/pwd_verify_data_by_nid.dart';
//import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:rxdart/rxdart.dart';
import '../../../data/state/introdata_state.dart';
import '../../../domain/usecase/get_pwd_verify_info.dart';
import '../../../domain/usecase/get_pwd_verify_info_by_nid.dart';
import '../../base/base_vm.dart';
import '../../helpers/datetimehelper.dart';
import '../../helpers/network_service.dart';
import '../../model/pwd_verify_data.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:barcode/barcode.dart';
import 'dart:typed_data';
//import 'package:external_path/external_path.dart';
import 'package:permission_handler/permission_handler.dart';

class PwdInformationVM extends BaseVM {

  //final User _user;

  final GetPWDVerifyInfoUseCase _getPWDVerifyInfoUseCase;
  final GetPwdVerifyInfoByNidUseCase _getPwdVerifyInfoByNidUseCase;

  bool isVisible = false;
  bool isSearchByNIDSuccess = false;
  PWDVerifyData? pwdVerifyData;
  PWDVerifyDataByNid? pwdVerifyDataByNid;
  String Msg ='';

  String FormID = '';
  String NID = '';
  String dateOfBirth = '';

  String dateOfBirthForNid = '';

  PwdInformationVM(this._getPWDVerifyInfoUseCase, this._getPwdVerifyInfoByNidUseCase,{busy = false}) : super(busy: busy);

  final PublishSubject<IntroDataState> _personalDataState = PublishSubject<IntroDataState>();

  Stream<IntroDataState> get personalDataState => _personalDataState.stream;


  @override
  void initState() {
    super.initState();
    print('initState');
  }

  /// 🔥 Load Bangla font as Base64
  Future<String> loadFont() async {
    final bytes = await rootBundle.load('assets/fonts/NotoSansBengali-Regular.ttf');
    return base64Encode(bytes.buffer.asUint8List());
  }


  /// 🔥 Generate Barcode as Base64 Image
  String generateBarcodeBase64(String data) {
    final barcode = Barcode.code128();

    final svg = barcode.toSvg(
      data,
      width: 200,
      height: 60,
      drawText: true,
    );

    return base64Encode(utf8.encode(svg));
  }

//  User get user => _user;

  void onClickOnDownloadPDF() async {
    final html = await generateHtml(pwdVerifyData);

    await Printing.layoutPdf(
      name: 'PWD_Information.pdf',
      onLayout: (format) async =>
      await Printing.convertHtml(
        format: format,
        html: html,
      ),
    );

   /* final bytes = await Printing.convertHtml(
      format: PdfPageFormat.a4,
      html: html,
    );

    await Printing.sharePdf(
      bytes: bytes,
      filename: "diss.pdf", // 🔥 dynamic file name
    );*/


   /* final bytes = await Printing.convertHtml(
      format: PdfPageFormat.a4,
      html: html,
    );

    final file = File('/storage/emulated/0/Download/${pwdVerifyData?.DisId??"dis-dss-regi"}.pdf');

    await file.writeAsBytes(bytes);

    print("Saved: ${file.path}");*/

    _personalDataState.sink
        .add(IntroDataState(isSuccess: false,  message: 'ডাউনলোড সম্পূর্ণ হয়েছে!', actionType: ActionType.ShowDialog));

  }

  void onClickOnDownloadPDF2() async {
    /*await Printing.sharePdf(
      bytes: await generatePdf(),
      filename: 'dis_card.pdf',
    );*/

    /*await Permission.storage.request();

    final bytes = await generatePdf();

    final path = await ExternalPath.getExternalStoragePublicDirectory(
        ExternalPath.DIRECTORY_DOWNLOADS);

    final file = File("$path/dis_card.pdf");

    await file.writeAsBytes(bytes);

    print("Saved to Downloads: $path");*/

    final bytes = await generatePdf();

    final directory = Directory('/storage/emulated/0/Download');

    /*final file = File('${directory.path}/${pwdVerifyData?.DisId ?? ""}_dis_regi_card.pdf');*/
    final file = File('${directory.path}/dis_regi_card.pdf');

    await file.writeAsBytes(bytes);

   /* _personalDataState.sink.add(IntroDataState(
        isSuccess: true,
        message: 'ডাউনলোড সম্পূর্ণ হয়েছে, ডাউনলোড ফোল্ডার চেক করুন ।',
        data:null
    ));*/
    _personalDataState.sink
        .add(IntroDataState(isSuccess: false,  message: 'ডাউনলোড সম্পূর্ণ হয়েছে, ডাউনলোড ফোল্ডার চেক করুন ।', actionType: ActionType.ShowDialog));

    print("Saved in Downloads sd");

  }

  void onClickOnSearch() async {
    //print('onClickOnSearch $NID  ${ DateTimeHelper.convertDate(dateOfBirth??'', "yyyy-MM-dd", "yyyy-MM-dd")}');

    bool connectivity = await NetworkService.hasInternetConnection();

    if(!connectivity) {
      _personalDataState.sink.add(IntroDataState(
          isSuccess: false,
          message: 'দুঃখিত, ইন্টারনেট সংযোগ নেই',
          data:null
      ));
      return;
    }

    if(FormID.isEmpty){
      _personalDataState.sink
          .add(IntroDataState(message: 'আইডি নম্বর লিখুন'));
    }else if(dateOfBirth.isEmpty) {
      _personalDataState.sink
          .add(IntroDataState(message: 'জন্ম তারিখ সিলেক্ট করুন'));
    }else {

      //print(dateOfBirth);

      final Map<String, dynamic> data = new Map<String, dynamic>();
      //data['DisId'] = "5544610404-04" ;
     // data['DateOfBirth'] ="1965-05-02";

      data['DisId'] = FormID;
      data['DateOfBirth'] = DateTimeHelper.convertDate(
          dateOfBirth ?? '', "yyyy-MM-dd", "yyyy-MM-dd");

      //print(data);

      _getPWDVerifyInfoUseCase.execute(params: data).then((event) {
        if(event!=null && event.data !=null) {
          pwdVerifyData = event.data;
          isVisible = true;
          notifyListeners();
        }else{
          pwdVerifyData = null;
          isVisible = false;
          Msg = 'দুঃখিত, কোন তথ্য খুঁজে পাওয়া যায়নি';
          /*_personalDataState.sink
              .add(IntroDataState(message: 'Invalid NID Or Date of Birth!'));*/
          notifyListeners();
        }
      });
    }
  }

  void unFocus(BuildContext context){
    FocusScope.of(context).unfocus();
    FocusScope.of(context).requestFocus(new FocusNode());
  }

  /*void onClickSearchByNID(){
    if(NID.isEmpty){
      _personalDataState.sink
          .add(IntroDataState(message: 'Empty NID No'));
      isSearchByNIDSuccess = false;
      notifyListeners();
    }else if(dateOfBirthForNid.isEmpty) {
      _personalDataState.sink
          .add(IntroDataState(message: 'Empty Date of Birth'));
      isSearchByNIDSuccess = false;
      notifyListeners();
    }else {
      final Map<String, dynamic> data = new Map<String, dynamic>();
      data['NID'] =NID;
      //"5996991062";
    //  "19862616240427353"; //"19712717751462146-02" ; "1971-06-19";
      data['DateOfBirth'] =
          DateTimeHelper.convertDate(
        dateOfBirthForNid ?? '', "yyyy-MM-dd", "yyyy-MM-dd"); // "1978-03-17";

      _getPwdVerifyInfoByNidUseCase.execute(params: data).then((event) {
        if (event != null && event.data != null) {
          //print("dataname ${event.data!.SysMsg ?? ""}");
          print("dataevent ${event}");
          pwdVerifyDataByNid = event.data;
          //Msg=event.data.

          print("data ${pwdVerifyDataByNid}");
          isSearchByNIDSuccess = true;
          notifyListeners();
        } else {
          Msg =event.message??"";
          isSearchByNIDSuccess = true;
          print("failMessage ${event.message} ${event.code}");
          notifyListeners();
          *//*_personalDataState.sink
              .add(IntroDataState(message: 'Invalid NID Or Date of Birth! ${event.message??""}'));*//*
        }
      });
    }
  }*/

  /// 🔥 Generate HTML with dynamic data
  Future<String> generateHtml(PWDVerifyData? data) async {
    final fontBase64 = await loadFont();
    final barcodeBase64 = generateBarcodeBase64(data?.DisId??"");

    return '''
      <!DOCTYPE html>
      <html>
      <head>
      <meta charset="UTF-8">
      
      <style>
      @font-face {
        font-family: 'BanglaFont';
        src: url(data:font/ttf;base64,$fontBase64);
      }
      
      body {
        font-family: 'BanglaFont';
        font-size: 14px;
      }
      
      .container {
        border: 1px solid black;
        padding: 144px;
        margin: 144px;
      }
      
      .header {
        font-size: 15px;
        text-align: center;
        font-weight: bold;
      }
      
      .barcode {
        text-align: left;
        margin-top: 10px;
      }
      
      .table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 10px;
      }
      
      .table td {
        border: 1px solid black;
        padding: 6px;
      }
      
      .footer {
        margin-top: 30px;
        font-size: 12px;
      }
      </style>
      </head>
      
      <body>
      
      <div class="container">
      
        <div class="header">
          গণপ্রজাতন্ত্রী বাংলাদেশ সরকার<br>
          সমাজসেবা অধিদপ্তর, আগারগাঁও, ঢাকা
        </div>
      
        <div class="barcode">
          <img src="data:image/svg+xml;base64,$barcodeBase64" style="width:200px;" />
        </div>
      
        <table class="table">
          <tr>
            <td>নিবন্ধন নম্বর</td>
            <td>${data?.DisId??""}</td>
          </tr>
          <tr>
            <td>Name</td>
            <td>${data?.NameEnglish??""}</td>
          </tr>
          <tr>
            <td>নাম</td>
            <td>${data?.NameBangla??""}</td>
          </tr>
          <tr>
            <td>বাবার নাম</td>
            <td>${data?.FatherName??""}</td>
          </tr>
          <tr>
            <td>মাতার নাম</td>
            <td>${data?.MotherName??""}</td>
          </tr>
          <tr>
            <td>প্রতিবন্ধিতার ধরন ও মাত্রা</td>
            <td>${data?.DisabilityType??""}  ${data?.DegreeofDisability??""}</td>
          </tr>
          <tr>
            <td>বর্তমান ঠিকানা</td>
            <td>${pwdVerifyData?.Place ?? ""},${pwdVerifyData?.UM ?? ""},${pwdVerifyData?.MCU ?? ""},${pwdVerifyData?.District ?? ""},${pwdVerifyData?.Divsion ?? ""}</td>
          </tr>
          <tr>
            <td>স্থায়ী ঠিকানা</td>
            <td>${pwdVerifyData?.Place ?? ""},${pwdVerifyData?.UM ?? ""},${pwdVerifyData?.MCU ?? ""},${pwdVerifyData?.District ?? ""},${pwdVerifyData?.Divsion ?? ""}</td>
          </tr>
        </table>
      
        <div class="footer">
         এই কার্ডটি অটোমেটিকভাবে তৈরি করা হয়েছে। স্বাক্ষরের প্রয়োজন নেই। ${DateTimeHelper.convertDateTimeToCustomFormatDate(new DateTime.now())}
        </div>
      
      </div>
      
      </body>
      </html>
      ''';
        }

  Future<Uint8List> generatePdf() async {
    final pdf = pw.Document();
    //final font = await PdfGoogleFonts.notoSansBengaliRegular();

    //final fontData = await rootBundle.load("assets/fonts/NotoSansBengali-Regular.ttf");
   /* final fontData = await rootBundle.load("assets/fonts/SolaimanLipi_Bold.ttf");
    final font = pw.Font.ttf(fontData);*/

    /// Load Bangla font
    final font = pw.Font.ttf(
      await rootBundle.load("assets/fonts/SolaimanLipi.ttf"),
      //await rootBundle.load("assets/fonts/HindSiliguri-Regular.ttf"),
      //await rootBundle.load("assets/fonts/NotoSansBengali-Regular.ttf"),
      //await rootBundle.load("assets/fonts/NotoSansBengali_ExtraCondensed-Regular.ttf"),
    );

    /*pw.Text(
      'বাংলা লেখা',
      style: pw.TextStyle(font: font),
    );*/

    final barcode = Barcode.code128();

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (context) {
          return pw.Container(
            padding: const pw.EdgeInsets.all(10),
            decoration: pw.BoxDecoration(
              border: pw.Border.all(),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [

                /// HEADER
                pw.Center(
                  child: pw.Column(
                    children: [
                      pw.Text('গণপ্রজাতন্ত্রী বাংলাদেশ সরকার',
                          style: pw.TextStyle(fontSize: 16,font: font)),
                      pw.Text('সমাজসেবা অধিদপ্তর, আগারগাঁও, ঢাকা',
                          style: pw.TextStyle(font: font,fontSize: 14)),
                    ],
                  ),
                ),

                pw.SizedBox(height: 10),

                /// BARCODE
                pw.Container(
                  height: 50,
                  width: 200,
                  child: pw.BarcodeWidget(
                    barcode: barcode,
                    data: '${pwdVerifyData?.DisId ?? ""}',
                    drawText: false,
                  ),
                ),

                pw.SizedBox(height: 10),

                /// TITLE
                pw.Center(
                  child: pw.Text('প্রতিবন্ধী ব্যক্তির তথ্য',
                      style: pw.TextStyle(font: font,fontSize: 11)),
                ),

                pw.SizedBox(height: 10),

                /// TABLE
                pw.Table(
                  border: pw.TableBorder.all(),
                  columnWidths: {
                    0: const pw.FlexColumnWidth(2),
                    1: const pw.FlexColumnWidth(3),
                  },
                  children: [
                    buildRow('নিবন্ধন নম্বর', '${pwdVerifyData?.DisId ?? ""}',font),
                    buildRow('Name', '${pwdVerifyData?.NameEnglish ?? ""}',font),
                    buildRow('নাম', '${pwdVerifyData?.NameBangla ?? ""}',font),
                    buildRow('বাবার নাম', '${pwdVerifyData?.FatherName ?? ""}',font),
                    buildRow('মাতার নাম', '${pwdVerifyData?.MotherName ?? ""}',font),
                    buildRow('প্রতিবন্ধিতার ধরন ও মাত্রা', "${pwdVerifyData?.DisabilityType??""}  ${pwdVerifyData?.DegreeofDisability??""}",font),
                    buildRow('বর্তমান ঠিকানা', "${pwdVerifyData?.Place ?? ""},${pwdVerifyData?.UM ?? ""},${pwdVerifyData?.MCU ?? ""},${pwdVerifyData?.District ?? ""},,${pwdVerifyData?.Divsion ?? ""}",font),
                    buildRow('স্থায়ী ঠিকানা', "${pwdVerifyData?.Place ?? ""},${pwdVerifyData?.UM ?? ""},${pwdVerifyData?.MCU ?? ""},${pwdVerifyData?.District ?? ""},,${pwdVerifyData?.Divsion ?? ""}",font),
                  ],
                ),

                pw.Spacer(),

                /// FOOTER
                pw.Text(
                  'এই কার্ডটি অটোমেটিকভাবে তৈরি করা হয়েছে। স্বাক্ষরের প্রয়োজন নেই। ${DateTimeHelper.convertDateTimeToCustomFormatDate(new DateTime.now())}',
                  style: pw.TextStyle(fontSize: 10,font: font),
                ),
              ],
            ),
          );
        },
      ),
    );

    return pdf.save();
  }

  pw.TableRow buildRow(String title, String value,var font) {

    return pw.TableRow(
      children: [
        pw.Padding(
          padding:  pw.EdgeInsets.all(5),
          child: pw.Text(title, style: pw.TextStyle(font: font,fontSize: 14),),
        ),
        pw.Padding(
          padding: const pw.EdgeInsets.all(5),
          child: pw.Text(value,style: pw.TextStyle(font: font,fontSize: 12)),
        ),
      ],
    );
  }

  @override
  void dispose() {
    print(' Records vm dispose');
    super.dispose();
  }

}