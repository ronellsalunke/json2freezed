import 'package:build/build.dart';
import 'package:json2freezed/builder.dart';
import 'package:test/test.dart';

void main() {
  test('uses default asset and generated directories', () {
    final builder = json2FreezedBuilder(BuilderOptions.empty);

    expect(builder.buildExtensions, {
      '^assets/{{}}.json': ['lib/generated/{{}}.dart'],
    });
  });

  test('uses configured input and output directories', () {
    final builder = json2FreezedBuilder(
      const BuilderOptions({
        'input_dir': 'samples',
        'output_dir': 'lib/src/generated',
      }),
    );

    expect(builder.buildExtensions, {
      '^samples/{{}}.json': ['lib/src/generated/{{}}.dart'],
    });
  });
}
