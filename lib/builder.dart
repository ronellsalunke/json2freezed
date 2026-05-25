import 'dart:async';

import 'package:build/build.dart';
import 'package:json2freezed/json2freezed.dart';
import 'package:path/path.dart' as p;

Builder json2FreezedBuilder(BuilderOptions options) => Json2FreezedBuilder(
  inputDir: _option(options, 'input_dir', 'assets'),
  outputDir: _option(options, 'output_dir', 'lib/generated'),
);

String _option(BuilderOptions options, String key, String defaultValue) {
  final value = options.config[key];
  if (value is! String || value.trim().isEmpty) {
    return defaultValue;
  }
  return p.url.normalize(value.trim()).replaceAll(RegExp(r'^/+|/+$'), '');
}

class Json2FreezedBuilder implements Builder {
  Json2FreezedBuilder({required this.inputDir, required this.outputDir});

  final String inputDir;
  final String outputDir;

  @override
  FutureOr<void> build(BuildStep buildStep) async {
    final inputId = buildStep.inputId;
    final inputPrefix = '$inputDir/';
    final relativeInputPath =
        inputId.path.startsWith(inputPrefix)
            ? inputId.path.substring(inputPrefix.length)
            : inputId.pathSegments.last;
    final outputId = AssetId(
      inputId.package,
      p.url.join(outputDir, p.url.setExtension(relativeInputPath, '.dart')),
    );

    final fileName = p.url.basenameWithoutExtension(inputId.path);
    final generatedCode = generateFreezedModel(
      fileName,
      await buildStep.readAsString(inputId),
    );
    await buildStep.writeAsString(outputId, generatedCode.code);
  }

  @override
  Map<String, List<String>> get buildExtensions => {
    '^$inputDir/{{}}.json': ['$outputDir/{{}}.dart'],
  };
}
