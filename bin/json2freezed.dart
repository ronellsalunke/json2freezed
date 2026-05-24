import 'dart:convert';
import 'dart:io';

import 'package:args/args.dart';
import 'package:io/io.dart';
import 'package:json2freezed/json2freezed.dart';
import 'package:path/path.dart' as p;

const _usage = '''
Generate Freezed Dart models from JSON.

Usage:
  json2freezed <ClassName> <json-file> [path]
  json2freezed <ClassName> --json-file <json-file> [--path <dir>]
  json2freezed <ClassName> --json '<json>' [--path <dir>]
  cat response.json | json2freezed <ClassName> [--path <dir>]

Examples:
  json2freezed MetroDataModel response.json lib/models
  json2freezed MetroDataModel --json-file response.json --path lib/models
  pbpaste | json2freezed MetroDataModel --path lib/models
''';

Future<void> main(List<String> arguments) async {
  final parser = _buildParser();

  try {
    final results = parser.parse(arguments);
    if (results.flag('help')) {
      stdout.write(_help(parser));
      return;
    }

    final command = await _parseCommand(results);
    final generated = generateFreezedModel(command.className, command.json);
    final outputDirectory = command.outputPath ?? Directory.current.path;
    final outputFile = File(p.join(outputDirectory, generated.fileName));

    if (outputFile.existsSync() && !command.overwrite) {
      _fail(
        '${outputFile.path} already exists. Pass --overwrite to replace it.',
        exitCode: ExitCode.cantCreate,
      );
    }

    outputFile.parent.createSync(recursive: true);
    outputFile.writeAsStringSync(generated.code);
    stdout.writeln(outputFile.path);
  } on ArgParserException catch (error) {
    _fail('${error.message}\n\n${_help(parser)}');
  } on _UsageException catch (error) {
    _fail('${error.message}\n\n${_help(parser)}');
  } on FormatException catch (error) {
    _fail(error.message, exitCode: ExitCode.data);
  } on Json2FreezedException catch (error) {
    _fail(error.message, exitCode: ExitCode.data);
  } on FileSystemException catch (error) {
    _fail(error.message, exitCode: ExitCode.ioError);
  }
}

ArgParser _buildParser() {
  return ArgParser()
    ..addOption(
      'json-file',
      abbr: 'f',
      help:
          'Read JSON from this file. You can also pass the file as a positional argument.',
      valueHelp: 'file',
    )
    ..addOption(
      'json',
      help:
          'Raw JSON string. If omitted and no file is provided, stdin is used.',
      valueHelp: 'json',
    )
    ..addOption(
      'path',
      abbr: 'p',
      help: 'Directory where the generated Dart file should be written.',
      valueHelp: 'dir',
    )
    ..addFlag(
      'overwrite',
      abbr: 'o',
      help: 'Replace the generated Dart file if it already exists.',
      negatable: false,
    )
    ..addFlag('help', abbr: 'h', help: 'Show this help.', negatable: false);
}

Future<_Command> _parseCommand(ArgResults results) async {
  final positional = results.rest;
  if (positional.isEmpty) {
    throw const _UsageException('Missing class name.');
  }
  if (positional.length > 3) {
    throw const _UsageException('Too many positional arguments.');
  }

  final className = positional[0];
  final jsonFileFromOption = results.option('json-file');
  final rawJson = results.option('json');

  if (jsonFileFromOption != null && rawJson != null) {
    throw const _UsageException('Use only one of --json-file or --json.');
  }

  final positionalJsonFile = positional.length >= 2 ? positional[1] : null;
  if (rawJson != null && positionalJsonFile != null) {
    throw const _UsageException(
      'Do not pass a positional JSON file when using --json.',
    );
  }
  if (jsonFileFromOption != null && positionalJsonFile != null) {
    throw const _UsageException(
      'Pass the JSON file either positionally or with --json-file, not both.',
    );
  }

  final outputPathFromOption = results.option('path');
  final positionalPath = positional.length >= 3 ? positional[2] : null;
  if (outputPathFromOption != null && positionalPath != null) {
    throw const _UsageException(
      'Pass the output path either positionally or with --path, not both.',
    );
  }

  final json = await _readJson(
    rawJson: rawJson,
    jsonFile: jsonFileFromOption ?? positionalJsonFile,
  );

  return _Command(
    className: className,
    json: json,
    outputPath: outputPathFromOption ?? positionalPath,
    overwrite: results.flag('overwrite'),
  );
}

Future<String> _readJson({
  required String? rawJson,
  required String? jsonFile,
}) async {
  if (rawJson != null) {
    return rawJson;
  }

  if (jsonFile != null) {
    if (jsonFile.endsWith('.dart')) {
      throw const _UsageException('Input must be raw JSON, not a Dart file.');
    }

    return File(jsonFile).readAsStringSync();
  }

  final input = await stdin.transform(utf8.decoder).join();
  if (input.trim().isEmpty) {
    throw const _UsageException(
      'No JSON provided. Pass a JSON file, --json, or pipe JSON on stdin.',
    );
  }
  return input;
}

class _UsageException implements Exception {
  const _UsageException(this.message);

  final String message;
}

String _help(ArgParser parser) => '$_usage\nOptions:\n${parser.usage}\n';

Never _fail(String message, {ExitCode exitCode = ExitCode.usage}) {
  stderr.writeln('json2freezed: $message');
  exit(exitCode.code);
}

class _Command {
  const _Command({
    required this.className,
    required this.json,
    required this.outputPath,
    required this.overwrite,
  });

  final String className;
  final String json;
  final String? outputPath;
  final bool overwrite;
}
