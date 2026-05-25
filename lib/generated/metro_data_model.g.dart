// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'metro_data_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MetroDataModel _$MetroDataModelFromJson(Map<String, dynamic> json) =>
    _MetroDataModel(
      city: json['city'] as String?,
      metroLines:
          (json['metroLines'] as List<dynamic>?)
              ?.map((e) => MetroLines.fromJson(e as Map<String, dynamic>))
              .toList(),
    );

Map<String, dynamic> _$MetroDataModelToJson(_MetroDataModel instance) =>
    <String, dynamic>{'city': instance.city, 'metroLines': instance.metroLines};

_MetroLines _$MetroLinesFromJson(Map<String, dynamic> json) => _MetroLines(
  name: json['name'] as String?,
  whatsappNumber: json['whatsappNumber'] as String?,
  route: json['route'] as String?,
  line: json['line'] as String?,
  color: json['color'] as String?,
);

Map<String, dynamic> _$MetroLinesToJson(_MetroLines instance) =>
    <String, dynamic>{
      'name': instance.name,
      'whatsappNumber': instance.whatsappNumber,
      'route': instance.route,
      'line': instance.line,
      'color': instance.color,
    };
