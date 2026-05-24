import 'package:json2freezed/json2freezed.dart';
import 'package:test/test.dart';

void main() {
  test('generates the metro model from a top-level list', () {
    final generated = generateFreezedModel('MetroDataModel', '''
[
  {
    "city": "Mumbai",
    "metroLines": [
      {
        "name": "Mumbai Metro One",
        "whatsappNumber": "+919670008889",
        "route": "Versova - Ghatkopar",
        "line": "Blue Line (Line 1)",
        "color": "blue"
      }
    ]
  },
  {
    "city": "Pune",
    "metroLines": [
      {
        "name": "Pune Metro",
        "whatsappNumber": "+919420101990",
        "route": "PCMC - Swargate",
        "line": "Purple Line (Line 1)",
        "color": "purple"
      }
    ]
  }
]
''');

    expect(generated.fileName, 'metro_data_model.dart');
    expect(generated.code, contains("part 'metro_data_model.freezed.dart';"));
    expect(
      generated.code,
      contains('abstract class MetroDataModel with _\$MetroDataModel'),
    );
    expect(generated.code, contains("@JsonKey(name: 'city') String? city,"));
    expect(
      generated.code,
      contains("@JsonKey(name: 'metroLines') List<MetroLines>? metroLines,"),
    );
    expect(
      generated.code,
      contains('abstract class MetroLines with _\$MetroLines'),
    );
    expect(
      generated.code,
      contains("@JsonKey(name: 'whatsappNumber') String? whatsappNumber,"),
    );
  });

  test('merges fields across array objects', () {
    final generated = generateFreezedModel('UserModel', '''
[
  {"id": 1, "name": "A"},
  {"id": 2.5, "email": "a@example.com"}
]
''');

    expect(generated.code, contains("@JsonKey(name: 'id') double? id,"));
    expect(generated.code, contains("@JsonKey(name: 'name') String? name,"));
    expect(generated.code, contains("@JsonKey(name: 'email') String? email,"));
  });

  test('handles keywords, invalid identifiers, and date time strings', () {
    final generated = generateFreezedModel('Invalid Keys', '''
{
  "class": "first",
  "1name": "second",
  "createdAt": "2026-05-24T10:15:30Z"
}
''');

    expect(generated.fileName, 'invalid_keys.dart');
    expect(generated.code, contains("@JsonKey(name: 'class') String? class_,"));
    expect(
      generated.code,
      contains("@JsonKey(name: '1name') String? value1name,"),
    );
    expect(
      generated.code,
      contains("@JsonKey(name: 'createdAt') DateTime? createdAt,"),
    );
  });

  test('escapes JSON keys in generated annotations', () {
    final generated = generateFreezedModel('Weird', '''
{
  "\$id": 1,
  "line\\nbreak": 2,
  "quote'key": 3
}
''');

    expect(generated.code, contains(r"@JsonKey(name: '\$id') int? id,"));
    expect(
      generated.code,
      contains(r"@JsonKey(name: 'line\nbreak') int? lineBreak,"),
    );
    expect(
      generated.code,
      contains(r"@JsonKey(name: 'quote\'key') int? quoteKey,"),
    );
  });

  test('uses fallback names for nested objects without valid identifiers', () {
    final generated = generateFreezedModel('Root', '''
{
  "!!!": {"x": 1},
  "???": [{"y": 2}]
}
''');

    expect(generated.code, contains("@JsonKey(name: '!!!') RootValue? value,"));
    expect(
      generated.code,
      contains("@JsonKey(name: '???') List<RootValue2>? value2,"),
    );
    expect(generated.code, contains('abstract class RootValue '));
    expect(generated.code, contains('abstract class RootValue2 '));
  });

  test('keeps nested class names unique by path', () {
    final generated = generateFreezedModel('User', '''
{
  "user": {"id": 1},
  "shipping": {"address": {"line1": "A"}},
  "billing": {"address": {"postcode": "B"}}
}
''');

    expect(generated.code, contains("@JsonKey(name: 'user') UserUser? user,"));
    expect(
      generated.code,
      contains("@JsonKey(name: 'address') Address? address"),
    );
    expect(
      generated.code,
      contains("@JsonKey(name: 'address') BillingAddress? address"),
    );
    expect(generated.code, contains('abstract class UserUser '));
    expect(generated.code, contains('abstract class Address '));
    expect(generated.code, contains('abstract class BillingAddress '));
  });

  test('preserves nullability for list elements', () {
    final generated = generateFreezedModel('Root', '''
{
  "values": [1, null],
  "items": [{"id": 1}, null]
}
''');

    expect(
      generated.code,
      contains("@JsonKey(name: 'values') List<int?>? values,"),
    );
    expect(
      generated.code,
      contains("@JsonKey(name: 'items') List<Items?>? items,"),
    );
  });

  test('avoids generated class names that shadow core Dart types', () {
    final generated = generateFreezedModel('Root', '''
{
  "dateTime": {"zone": "UTC"},
  "createdAt": "2026-05-24T10:15:30Z",
  "list": [{"value": 1}]
}
''');

    expect(
      generated.code,
      contains("@JsonKey(name: 'dateTime') DateTimeModel? dateTime,"),
    );
    expect(
      generated.code,
      contains("@JsonKey(name: 'createdAt') DateTime? createdAt,"),
    );
    expect(
      generated.code,
      contains("@JsonKey(name: 'list') List<ListModel>? list,"),
    );
    expect(generated.code, contains('abstract class DateTimeModel '));
    expect(generated.code, contains('abstract class ListModel '));
  });

  test('rejects primitive top-level JSON', () {
    expect(
      () => generateFreezedModel('Thing', '"nope"'),
      throwsA(isA<Json2FreezedException>()),
    );
  });
}
