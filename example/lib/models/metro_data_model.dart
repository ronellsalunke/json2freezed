import 'package:freezed_annotation/freezed_annotation.dart';

part 'metro_data_model.freezed.dart';
part 'metro_data_model.g.dart';

@freezed
abstract class MetroDataModel with _$MetroDataModel {
  const factory MetroDataModel({String? city, List<MetroLines>? metroLines}) =
      _MetroDataModel;

  factory MetroDataModel.fromJson(Map<String, Object?> json) =>
      _$MetroDataModelFromJson(json);
}

@freezed
abstract class MetroLines with _$MetroLines {
  const factory MetroLines({
    String? name,
    String? whatsappNumber,
    String? route,
    String? line,
    String? color,
  }) = _MetroLines;

  factory MetroLines.fromJson(Map<String, Object?> json) =>
      _$MetroLinesFromJson(json);
}
