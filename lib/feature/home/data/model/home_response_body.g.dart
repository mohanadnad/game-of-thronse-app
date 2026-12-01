// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_response_body.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HomeResponseBody _$HomeResponseBodyFromJson(Map<String, dynamic> json) =>
    HomeResponseBody(
      id: (json['id'] as num).toInt(),
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      title: json['title'] as String,
      family: json['family'] as String,
      imageUrl: json['imageUrl'] as String,
    );

Map<String, dynamic> _$HomeResponseBodyToJson(HomeResponseBody instance) =>
    <String, dynamic>{
      'id': instance.id,
      'firstName': instance.firstName,
      'lastName': instance.lastName,
      'title': instance.title,
      'family': instance.family,
      'imageUrl': instance.imageUrl,
    };
