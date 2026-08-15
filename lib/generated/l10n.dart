// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(_current != null,
        'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.');
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(instance != null,
        'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?');
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `DIS Mobile`
  String get appName {
    return Intl.message(
      'DIS Mobile',
      name: 'appName',
      desc: '',
      args: [],
    );
  }

  /// `সূচনা অংশ`
  String get introPartLabel {
    return Intl.message(
      'সূচনা অংশ',
      name: 'introPartLabel',
      desc: '',
      args: [],
    );
  }

  /// `Next`
  String get nextEn {
    return Intl.message(
      'Next',
      name: 'nextEn',
      desc: '',
      args: [],
    );
  }

  /// `পরবর্তী`
  String get nextBl {
    return Intl.message(
      'পরবর্তী',
      name: 'nextBl',
      desc: '',
      args: [],
    );
  }

  /// `1 / 4`
  String get oneOfFour {
    return Intl.message(
      '1 / 4',
      name: 'oneOfFour',
      desc: '',
      args: [],
    );
  }

  /// `2 / 4`
  String get twoOfFour {
    return Intl.message(
      '2 / 4',
      name: 'twoOfFour',
      desc: '',
      args: [],
    );
  }

  /// `3 / 4`
  String get threeOfFour {
    return Intl.message(
      '3 / 4',
      name: 'threeOfFour',
      desc: '',
      args: [],
    );
  }

  /// `4 / 4`
  String get fourOfFour {
    return Intl.message(
      '4 / 4',
      name: 'fourOfFour',
      desc: '',
      args: [],
    );
  }

  /// `Name of the PWD : In English (Capital Letter)`
  String get nameInEn {
    return Intl.message(
      'Name of the PWD : In English (Capital Letter)',
      name: 'nameInEn',
      desc: '',
      args: [],
    );
  }

  /// `অ.১. প্রতিবন্ধী ব্যক্তির নাম : বাংলায়`
  String get nameInBl {
    return Intl.message(
      'অ.১. প্রতিবন্ধী ব্যক্তির নাম : বাংলায়',
      name: 'nameInBl',
      desc: '',
      args: [],
    );
  }

  /// `A.2. Nationality`
  String get nationalityInEn {
    return Intl.message(
      'A.2. Nationality',
      name: 'nationalityInEn',
      desc: '',
      args: [],
    );
  }

  /// `অ.২. জাতীয়তা`
  String get nationalityInBl {
    return Intl.message(
      'অ.২. জাতীয়তা',
      name: 'nationalityInBl',
      desc: '',
      args: [],
    );
  }

  /// `A.3. Ethnicity`
  String get ethnicityInEn {
    return Intl.message(
      'A.3. Ethnicity',
      name: 'ethnicityInEn',
      desc: '',
      args: [],
    );
  }

  /// `অ.৩. জাতিসত্তা`
  String get ethnicityInBl {
    return Intl.message(
      'অ.৩. জাতিসত্তা',
      name: 'ethnicityInBl',
      desc: '',
      args: [],
    );
  }

  /// `A.4. Mother’s Name`
  String get motherNameInEn {
    return Intl.message(
      'A.4. Mother’s Name',
      name: 'motherNameInEn',
      desc: '',
      args: [],
    );
  }

  /// `অ.৪. মাতার নাম`
  String get motherNameInBl {
    return Intl.message(
      'অ.৪. মাতার নাম',
      name: 'motherNameInBl',
      desc: '',
      args: [],
    );
  }

  /// `A.5. Father’s Name`
  String get fatherNameInEn {
    return Intl.message(
      'A.5. Father’s Name',
      name: 'fatherNameInEn',
      desc: '',
      args: [],
    );
  }

  /// `অ.৫. পিতার নাম`
  String get fatherNameInBl {
    return Intl.message(
      'অ.৫. পিতার নাম',
      name: 'fatherNameInBl',
      desc: '',
      args: [],
    );
  }

  /// `A.6. Spouse Name`
  String get spouseNameInEn {
    return Intl.message(
      'A.6. Spouse Name',
      name: 'spouseNameInEn',
      desc: '',
      args: [],
    );
  }

  /// `অ.৬. স্বামী/স্ত্রীর নাম`
  String get spouseNameInBl {
    return Intl.message(
      'অ.৬. স্বামী/স্ত্রীর নাম',
      name: 'spouseNameInBl',
      desc: '',
      args: [],
    );
  }

  /// `A.7. Guardian’s Name`
  String get guardianNameInEn {
    return Intl.message(
      'A.7. Guardian’s Name',
      name: 'guardianNameInEn',
      desc: '',
      args: [],
    );
  }

  /// `অ.৭. অভিভাবকের নাম`
  String get guardianNameInBl {
    return Intl.message(
      'অ.৭. অভিভাবকের নাম',
      name: 'guardianNameInBl',
      desc: '',
      args: [],
    );
  }

  /// `A.8. Name of the information provider (If the PWD is unable to provide the information)`
  String get informerNameInEn {
    return Intl.message(
      'A.8. Name of the information provider (If the PWD is unable to provide the information)',
      name: 'informerNameInEn',
      desc: '',
      args: [],
    );
  }

  /// `অ.৮. তথ্য প্রদানকারীর নাম (প্রতিবন্ধী ব্যক্তি তথ্য প্রদানে সক্ষম না হলে)`
  String get informerNameInBl {
    return Intl.message(
      'অ.৮. তথ্য প্রদানকারীর নাম (প্রতিবন্ধী ব্যক্তি তথ্য প্রদানে সক্ষম না হলে)',
      name: 'informerNameInBl',
      desc: '',
      args: [],
    );
  }

  /// `A.9. Relation between the information provider and the PWD`
  String get informerRelationInEn {
    return Intl.message(
      'A.9. Relation between the information provider and the PWD',
      name: 'informerRelationInEn',
      desc: '',
      args: [],
    );
  }

  /// `অ.৯. তথ্য প্রদানকারীর সঙ্গে প্রতিবন্ধী ব্যক্তির সম্পর্ক`
  String get informerRelationBl {
    return Intl.message(
      'অ.৯. তথ্য প্রদানকারীর সঙ্গে প্রতিবন্ধী ব্যক্তির সম্পর্ক',
      name: 'informerRelationBl',
      desc: '',
      args: [],
    );
  }

  /// `Mobile No . of the PWD/Guardian`
  String get guardianMobileNo {
    return Intl.message(
      'Mobile No . of the PWD/Guardian',
      name: 'guardianMobileNo',
      desc: '',
      args: [],
    );
  }

  /// `E-mail Address`
  String get emailAddress {
    return Intl.message(
      'E-mail Address',
      name: 'emailAddress',
      desc: '',
      args: [],
    );
  }

  /// `1. Date of Birth (AD), Age (in complete year) & Place of Birth (Write down the age if date of birth is not found)`
  String get dateOfBirthInfoEn {
    return Intl.message(
      '1. Date of Birth (AD), Age (in complete year) & Place of Birth (Write down the age if date of birth is not found)',
      name: 'dateOfBirthInfoEn',
      desc: '',
      args: [],
    );
  }

  /// `১. জন্মতারিখ (খ্রিস্টাব্দে), বয়স (পূর্ণ বছরে) ও জন্মস্থান (জন্মতারিখ পাওয়া না গেলে বয়স লিখতে হবে) `
  String get dateOfBirthInfoBl {
    return Intl.message(
      '১. জন্মতারিখ (খ্রিস্টাব্দে), বয়স (পূর্ণ বছরে) ও জন্মস্থান (জন্মতারিখ পাওয়া না গেলে বয়স লিখতে হবে) ',
      name: 'dateOfBirthInfoBl',
      desc: '',
      args: [],
    );
  }

  /// `Date Of Birth`
  String get dateOfBirth {
    return Intl.message(
      'Date Of Birth',
      name: 'dateOfBirth',
      desc: '',
      args: [],
    );
  }

  /// `Age`
  String get ageEn {
    return Intl.message(
      'Age',
      name: 'ageEn',
      desc: '',
      args: [],
    );
  }

  /// `বয়স`
  String get ageBl {
    return Intl.message(
      'বয়স',
      name: 'ageBl',
      desc: '',
      args: [],
    );
  }

  /// `Birthplace`
  String get birthplaceEn {
    return Intl.message(
      'Birthplace',
      name: 'birthplaceEn',
      desc: '',
      args: [],
    );
  }

  /// `জন্মস্থান`
  String get birthplaceBl {
    return Intl.message(
      'জন্মস্থান',
      name: 'birthplaceBl',
      desc: '',
      args: [],
    );
  }

  /// `2. No. of family members`
  String get familyInfoEn {
    return Intl.message(
      '2. No. of family members',
      name: 'familyInfoEn',
      desc: '',
      args: [],
    );
  }

  /// `২. পরিবারের সদস্য সংখ্যা*`
  String get familyInfoBl {
    return Intl.message(
      '২. পরিবারের সদস্য সংখ্যা*',
      name: 'familyInfoBl',
      desc: '',
      args: [],
    );
  }

  /// `Male`
  String get maleEn {
    return Intl.message(
      'Male',
      name: 'maleEn',
      desc: '',
      args: [],
    );
  }

  /// `পুরুষ`
  String get maleBl {
    return Intl.message(
      'পুরুষ',
      name: 'maleBl',
      desc: '',
      args: [],
    );
  }

  /// `Female`
  String get femaleEn {
    return Intl.message(
      'Female',
      name: 'femaleEn',
      desc: '',
      args: [],
    );
  }

  /// `মহিলা`
  String get femaleBl {
    return Intl.message(
      'মহিলা',
      name: 'femaleBl',
      desc: '',
      args: [],
    );
  }

  /// `ThirdGender`
  String get thirdGenderEn {
    return Intl.message(
      'ThirdGender',
      name: 'thirdGenderEn',
      desc: '',
      args: [],
    );
  }

  /// `হিজড়া`
  String get thirdGenderBl {
    return Intl.message(
      'হিজড়া',
      name: 'thirdGenderBl',
      desc: '',
      args: [],
    );
  }

  /// `Total`
  String get totalEn {
    return Intl.message(
      'Total',
      name: 'totalEn',
      desc: '',
      args: [],
    );
  }

  /// `মোট`
  String get totalBl {
    return Intl.message(
      'মোট',
      name: 'totalBl',
      desc: '',
      args: [],
    );
  }

  /// `National ID No of PWD/'s.`
  String get nationalId {
    return Intl.message(
      'National ID No of PWD/\'s.',
      name: 'nationalId',
      desc: '',
      args: [],
    );
  }

  /// `অথবা`
  String get orBl {
    return Intl.message(
      'অথবা',
      name: 'orBl',
      desc: '',
      args: [],
    );
  }

  /// `Birth Registration No of PWD/'s. (if any)`
  String get birthRegistrationNo {
    return Intl.message(
      'Birth Registration No of PWD/\'s. (if any)',
      name: 'birthRegistrationNo',
      desc: '',
      args: [],
    );
  }

  /// `Permanent Address`
  String get permanentAddressEn {
    return Intl.message(
      'Permanent Address',
      name: 'permanentAddressEn',
      desc: '',
      args: [],
    );
  }

  /// `স্থায়ী ঠিকানা`
  String get permanentAddressBl {
    return Intl.message(
      'স্থায়ী ঠিকানা',
      name: 'permanentAddressBl',
      desc: '',
      args: [],
    );
  }

  /// `Division`
  String get perDivisionEn {
    return Intl.message(
      'Division',
      name: 'perDivisionEn',
      desc: '',
      args: [],
    );
  }

  /// `বিভাগ`
  String get perDivisionBl {
    return Intl.message(
      'বিভাগ',
      name: 'perDivisionBl',
      desc: '',
      args: [],
    );
  }

  /// `District`
  String get perDistrictEn {
    return Intl.message(
      'District',
      name: 'perDistrictEn',
      desc: '',
      args: [],
    );
  }

  /// `জেলা`
  String get perDistrictBL {
    return Intl.message(
      'জেলা',
      name: 'perDistrictBL',
      desc: '',
      args: [],
    );
  }

  /// `Type (City corp/Upazila/Municipality) `
  String get perTypeEn {
    return Intl.message(
      'Type (City corp/Upazila/Municipality) ',
      name: 'perTypeEn',
      desc: '',
      args: [],
    );
  }

  /// `ধরণ (সিটি কর্পোরেশন/উপজেলা/পৌরসভা)`
  String get perTypeBl {
    return Intl.message(
      'ধরণ (সিটি কর্পোরেশন/উপজেলা/পৌরসভা)',
      name: 'perTypeBl',
      desc: '',
      args: [],
    );
  }

  /// `City corp/Upazila/Municipality`
  String get perCityEn {
    return Intl.message(
      'City corp/Upazila/Municipality',
      name: 'perCityEn',
      desc: '',
      args: [],
    );
  }

  /// `সিটি কর্পোরেশন/উপজেলা/পৌরসভা`
  String get perCityBl {
    return Intl.message(
      'সিটি কর্পোরেশন/উপজেলা/পৌরসভা',
      name: 'perCityBl',
      desc: '',
      args: [],
    );
  }

  /// `Union/Municipality`
  String get perUnionEn {
    return Intl.message(
      'Union/Municipality',
      name: 'perUnionEn',
      desc: '',
      args: [],
    );
  }

  /// `ইউনিয়ন/পৌরসভা`
  String get perUnionBl {
    return Intl.message(
      'ইউনিয়ন/পৌরসভা',
      name: 'perUnionBl',
      desc: '',
      args: [],
    );
  }

  /// `Ward`
  String get perWardEn {
    return Intl.message(
      'Ward',
      name: 'perWardEn',
      desc: '',
      args: [],
    );
  }

  /// `ওয়ার্ড`
  String get perWardBl {
    return Intl.message(
      'ওয়ার্ড',
      name: 'perWardBl',
      desc: '',
      args: [],
    );
  }

  /// `House/Road No. & Name/Village`
  String get perHouseEn {
    return Intl.message(
      'House/Road No. & Name/Village',
      name: 'perHouseEn',
      desc: '',
      args: [],
    );
  }

  /// `বাড়ি/সড়ক নম্বর ও নাম/গ্রাম`
  String get perHouseBl {
    return Intl.message(
      'বাড়ি/সড়ক নম্বর ও নাম/গ্রাম',
      name: 'perHouseBl',
      desc: '',
      args: [],
    );
  }

  /// `If present and permanent address is same then please tick the left side box`
  String get permanentAddressInfoEn {
    return Intl.message(
      'If present and permanent address is same then please tick the left side box',
      name: 'permanentAddressInfoEn',
      desc: '',
      args: [],
    );
  }

  /// `বর্তমান ঠিকানা ও স্থায়ী ঠিকানা একই হলে বাম পাশের বক্সে টিক চিহ্ন দিন `
  String get permanentAddressInfoBl {
    return Intl.message(
      'বর্তমান ঠিকানা ও স্থায়ী ঠিকানা একই হলে বাম পাশের বক্সে টিক চিহ্ন দিন ',
      name: 'permanentAddressInfoBl',
      desc: '',
      args: [],
    );
  }

  /// `Present Address`
  String get presentAddressEn {
    return Intl.message(
      'Present Address',
      name: 'presentAddressEn',
      desc: '',
      args: [],
    );
  }

  /// `বর্তমান ঠিকানা`
  String get presentAddressBl {
    return Intl.message(
      'বর্তমান ঠিকানা',
      name: 'presentAddressBl',
      desc: '',
      args: [],
    );
  }

  /// `Type of Residence:`
  String get typeOfResidence {
    return Intl.message(
      'Type of Residence:',
      name: 'typeOfResidence',
      desc: '',
      args: [],
    );
  }

  /// `সেকশন-১`
  String get section1Bl {
    return Intl.message(
      'সেকশন-১',
      name: 'section1Bl',
      desc: '',
      args: [],
    );
  }

  /// `Enter the Block Number`
  String get enterBlockNumber {
    return Intl.message(
      'Enter the Block Number',
      name: 'enterBlockNumber',
      desc: '',
      args: [],
    );
  }

  /// `Block Number`
  String get blockNumber {
    return Intl.message(
      'Block Number',
      name: 'blockNumber',
      desc: '',
      args: [],
    );
  }

  /// `Province:`
  String get province {
    return Intl.message(
      'Province:',
      name: 'province',
      desc: '',
      args: [],
    );
  }

  /// `Retry`
  String get retry {
    return Intl.message(
      'Retry',
      name: 'retry',
      desc: '',
      args: [],
    );
  }

  /// `Ktp address is required`
  String get ktpAddressRequiredError {
    return Intl.message(
      'Ktp address is required',
      name: 'ktpAddressRequiredError',
      desc: '',
      args: [],
    );
  }

  /// `Ktp address is up to 100 characters only`
  String get ktpAddressMaxCharError {
    return Intl.message(
      'Ktp address is up to 100 characters only',
      name: 'ktpAddressMaxCharError',
      desc: '',
      args: [],
    );
  }

  /// `Province is required`
  String get provinceRequiredError {
    return Intl.message(
      'Province is required',
      name: 'provinceRequiredError',
      desc: '',
      args: [],
    );
  }

  /// `Residence is required`
  String get residenceRequiredError {
    return Intl.message(
      'Residence is required',
      name: 'residenceRequiredError',
      desc: '',
      args: [],
    );
  }

  /// `Block is required`
  String get blockNumberRequiredError {
    return Intl.message(
      'Block is required',
      name: 'blockNumberRequiredError',
      desc: '',
      args: [],
    );
  }

  /// `Review Data`
  String get reviewData {
    return Intl.message(
      'Review Data',
      name: 'reviewData',
      desc: '',
      args: [],
    );
  }

  /// `Finish`
  String get finish {
    return Intl.message(
      'Finish',
      name: 'finish',
      desc: '',
      args: [],
    );
  }
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
