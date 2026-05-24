final class FreezedClass {
  const FreezedClass({required this.name, required this.fields});

  final String name;
  final List<FreezedField> fields;

  FreezedClass copyWith({List<FreezedField>? fields}) {
    return FreezedClass(name: name, fields: fields ?? this.fields);
  }
}

final class FreezedField {
  const FreezedField({
    required this.jsonKey,
    required this.dartName,
    required this.type,
  });

  final String jsonKey;
  final String dartName;
  final DartType type;

  FreezedField copyWith({DartType? type}) {
    return FreezedField(
      jsonKey: jsonKey,
      dartName: dartName,
      type: type ?? this.type,
    );
  }
}

sealed class DartType {
  const DartType();

  String get code;
}

enum ScalarDartType implements DartType {
  dynamic('dynamic'),
  boolean('bool'),
  integer('int'),
  double('double'),
  string('String'),
  dateTime('DateTime');

  const ScalarDartType(this.code);

  @override
  final String code;
}

final class ObjectDartType extends DartType {
  const ObjectDartType(this.name);

  final String name;

  @override
  String get code => name;

  @override
  bool operator ==(Object other) {
    return other is ObjectDartType && other.name == name;
  }

  @override
  int get hashCode => Object.hash(ObjectDartType, name);
}

final class ListDartType extends DartType {
  const ListDartType(this.itemType, {this.itemNullable = false});

  final DartType itemType;
  final bool itemNullable;

  @override
  String get code => 'List<${itemType.code}${itemNullable ? '?' : ''}>';

  @override
  bool operator ==(Object other) {
    return other is ListDartType &&
        other.itemType == itemType &&
        other.itemNullable == itemNullable;
  }

  @override
  int get hashCode => Object.hash(ListDartType, itemType, itemNullable);
}
