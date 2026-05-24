import 'dart:convert';

import 'package:dart_style/dart_style.dart';

import 'exceptions.dart';
import 'inference.dart';
import 'naming.dart';
import 'renderer.dart';

/// Generated Freezed source and its suggested file name.
class GeneratedFreezedModel {
  /// Creates generated model output.
  const GeneratedFreezedModel({required this.fileName, required this.code});

  /// The generated Dart file name, for example `user_model.dart`.
  final String fileName;

  /// Formatted Dart source for the generated model file.
  final String code;
}

/// Generates a Freezed model library from [jsonInput].
///
/// The [classNameInput] is normalized to `PascalCase`, and [jsonInput] must be
/// a JSON object or an array containing JSON objects.
GeneratedFreezedModel generateFreezedModel(
  String classNameInput,
  String jsonInput,
) {
  final className = toPascalCase(classNameInput);
  if (className.isEmpty) {
    throw const Json2FreezedException(
      'Class name must contain at least one letter or digit.',
    );
  }

  final Object? decoded;
  try {
    decoded = jsonDecode(jsonInput);
  } on FormatException catch (error) {
    throw Json2FreezedException('Invalid JSON: ${error.message}');
  }

  final classes = inferClasses(className, decoded);
  final fileName = dartFileName(className);
  final rawCode = renderLibrary(fileName: fileName, classes: classes);

  return GeneratedFreezedModel(
    fileName: fileName,
    code: DartFormatter(
      languageVersion: DartFormatter.latestLanguageVersion,
    ).format(rawCode),
  );
}

/// Returns the generated Dart file name for [className].
String dartFileName(String className) => '${toSnakeCase(className)}.dart';
