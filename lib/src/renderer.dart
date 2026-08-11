import 'models.dart';

String renderLibrary({
  required String fileName,
  required List<FreezedClass> classes,
}) {
  final stem = fileName.substring(0, fileName.length - '.dart'.length);
  final buffer =
      StringBuffer()
        ..writeln(
          "import 'package:freezed_annotation/freezed_annotation.dart';",
        )
        ..writeln()
        ..writeln("part '$stem.freezed.dart';")
        ..writeln("part '$stem.g.dart';");

  for (final classDef in classes) {
    buffer
      ..writeln()
      ..write(_renderClass(classDef));
  }

  return buffer.toString();
}

String _renderClass(FreezedClass classDef) {
  final buffer =
      StringBuffer()
        ..writeln('@freezed')
        ..writeln('abstract class ${classDef.name} with _\$${classDef.name} {')
        ..writeln('  const factory ${classDef.name}({');

  final usedNames = <String>{};
  for (final field in classDef.fields) {
    final dartName = _dedupeName(field.dartName, usedNames);
    final jsonKeyAnnotation =
        field.jsonKey == dartName
            ? ''
            : "@JsonKey(name: '${_escapeDartSingleQuotedString(field.jsonKey)}') ";
    buffer.writeln('    $jsonKeyAnnotation${field.type.code}? $dartName,');
  }

  buffer
    ..writeln('  }) = _${classDef.name};')
    ..writeln()
    ..writeln(
      '  factory ${classDef.name}.fromJson(Map<String, Object?> json) => '
      '_\$${classDef.name}FromJson(json);',
    )
    ..writeln('}');

  return buffer.toString();
}

String _dedupeName(String name, Set<String> usedNames) {
  if (usedNames.add(name)) {
    return name;
  }

  var index = 2;
  while (!usedNames.add('$name$index')) {
    index++;
  }
  return '$name$index';
}

String _escapeDartSingleQuotedString(String input) {
  final buffer = StringBuffer();
  for (final codeUnit in input.codeUnits) {
    switch (codeUnit) {
      case 8:
        buffer.write(r'\b');
      case 9:
        buffer.write(r'\t');
      case 10:
        buffer.write(r'\n');
      case 12:
        buffer.write(r'\f');
      case 13:
        buffer.write(r'\r');
      case 36:
        buffer.write(r'\$');
      case 39:
        buffer.write(r"\'");
      case 92:
        buffer.write(r'\\');
      case < 32:
        buffer.write(r'\u{');
        buffer.write(codeUnit.toRadixString(16));
        buffer.write('}');
      default:
        buffer.writeCharCode(codeUnit);
    }
  }
  return buffer.toString();
}
