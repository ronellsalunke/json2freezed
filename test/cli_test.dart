import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:test/test.dart';

void main() {
  test('cli writes generated file to requested path', () async {
    final tempDir = Directory.systemTemp.createTempSync('json2freezed_');
    addTearDown(() => tempDir.deleteSync(recursive: true));

    final inputFile = File(p.join(tempDir.path, 'response.json'))
      ..writeAsStringSync('{"city":"Mumbai"}');
    final outputDir = Directory(p.join(tempDir.path, 'models'));

    final result = await Process.run(Platform.resolvedExecutable, [
      'run',
      'bin/json2freezed.dart',
      'MetroDataModel',
      inputFile.path,
      outputDir.path,
    ]);

    expect(result.exitCode, 0, reason: result.stderr.toString());
    final outputFile = File(p.join(outputDir.path, 'metro_data_model.dart'));
    expect(outputFile.existsSync(), isTrue);
    expect(
      outputFile.readAsStringSync(),
      contains('abstract class MetroDataModel with _\$MetroDataModel'),
    );
  });

  test('cli refuses to overwrite without flag', () async {
    final tempDir = Directory.systemTemp.createTempSync('json2freezed_');
    addTearDown(() => tempDir.deleteSync(recursive: true));

    File(
      p.join(tempDir.path, 'response.json'),
    ).writeAsStringSync('{"city":"Mumbai"}');
    File(
      p.join(tempDir.path, 'metro_data_model.dart'),
    ).writeAsStringSync('// keep me');

    final result = await Process.run(Platform.resolvedExecutable, [
      'run',
      'bin/json2freezed.dart',
      'MetroDataModel',
      p.join(tempDir.path, 'response.json'),
      tempDir.path,
    ]);

    expect(result.exitCode, isNot(0));
    expect(result.stderr.toString(), contains('already exists'));
  });

  test('cli reads JSON from stdin', () async {
    final tempDir = Directory.systemTemp.createTempSync('json2freezed_');
    addTearDown(() => tempDir.deleteSync(recursive: true));

    final process = await Process.start(Platform.resolvedExecutable, [
      'run',
      'bin/json2freezed.dart',
      'MetroDataModel',
      '--path',
      tempDir.path,
    ]);
    process.stdin.write('{"city":"Mumbai"}');
    await process.stdin.close();

    expect(await process.exitCode, 0);
    expect(
      File(p.join(tempDir.path, 'metro_data_model.dart')).existsSync(),
      isTrue,
    );
  });

  test('cli rejects extra positional argument with --json', () async {
    final tempDir = Directory.systemTemp.createTempSync('json2freezed_');
    addTearDown(() => tempDir.deleteSync(recursive: true));

    final result = await Process.run(Platform.resolvedExecutable, [
      'run',
      'bin/json2freezed.dart',
      'MetroDataModel',
      '--json',
      '{"city":"Mumbai"}',
      tempDir.path,
    ]);

    expect(result.exitCode, 64);
    expect(
      result.stderr.toString(),
      contains('Do not pass a positional JSON file when using --json.'),
    );
  });

  test('cli writes escaped JSON keys from --json input', () async {
    final tempDir = Directory.systemTemp.createTempSync('json2freezed_');
    addTearDown(() => tempDir.deleteSync(recursive: true));

    final result = await Process.run(Platform.resolvedExecutable, [
      'run',
      'bin/json2freezed.dart',
      'Weird',
      '--json',
      '{"\$id":1,"line\\nbreak":2}',
      '--path',
      tempDir.path,
    ]);

    expect(result.exitCode, 0, reason: result.stderr.toString());
    final output = File(p.join(tempDir.path, 'weird.dart')).readAsStringSync();
    expect(output, contains(r"@JsonKey(name: '\$id') int? id,"));
    expect(output, contains(r"@JsonKey(name: 'line\nbreak') int? lineBreak,"));
  });
}
