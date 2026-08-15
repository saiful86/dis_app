// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_office_address.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetOfficeAddress _$GetOfficeAddressFromJson(Map<String, dynamic> json) =>
    GetOfficeAddress(
      Address: json['Address'] as String?,
      Office: json['Office'] as String?,
      Mobile: json['Mobile'] as String?,
      Email: json['Email'] as String?,
    );

Map<String, dynamic> _$GetOfficeAddressToJson(GetOfficeAddress instance) =>
    <String, dynamic>{
      'Address': instance.Address,
      'Office': instance.Office,
      'Mobile': instance.Mobile,
      'Email': instance.Email,
    };
