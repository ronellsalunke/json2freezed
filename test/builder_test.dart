import 'package:build/build.dart';
import 'package:build_test/build_test.dart';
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

  test('generates Dart source from a JSON asset', () async {
    final builder = json2FreezedBuilder(BuilderOptions.empty);

    await testBuilder(
      builder,
      {
        'json2freezed|assets/user.json': '''
{
  "id": 1,
  "name": "Ada",
  "profile": {
    "active": true
  }
}
''',
      },
      outputs: {
        'json2freezed|lib/generated/user.dart': decodedMatches(
          allOf(
            contains("part 'user.freezed.dart';"),
            contains('abstract class User with _\$User'),
            contains("@JsonKey(name: 'id') int? id,"),
            contains("@JsonKey(name: 'name') String? name,"),
            contains("@JsonKey(name: 'profile') Profile? profile,"),
            contains('abstract class Profile with _\$Profile'),
            contains("@JsonKey(name: 'active') bool? active"),
          ),
        ),
      },
    );
  });
}
