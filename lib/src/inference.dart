import 'exceptions.dart';
import 'models.dart';
import 'naming.dart';

List<FreezedClass> inferClasses(String rootClassName, Object? value) {
  final collector = _ClassCollector();
  final className = collector.classNameFor(
    path: r'$',
    preferredName: rootClassName,
    fallbackPrefix: 'Root',
  );
  _inferRootClass(className, value, collector);
  collector.moveToFront(className);
  return collector.classes;
}

void _inferRootClass(
  String className,
  Object? value,
  _ClassCollector collector,
) {
  switch (value) {
    case Map<String, Object?> map:
      _inferObjectClass(className, map, collector, path: r'$');
    case List<Object?> items:
      final objects = items.whereType<Map<String, Object?>>().toList();
      if (objects.isEmpty) {
        throw const Json2FreezedException(
          'Top-level JSON array must contain at least one object.',
        );
      }

      final unsupported = items.any(
        (item) => item != null && item is! Map<String, Object?>,
      );
      if (unsupported) {
        throw const Json2FreezedException(
          'Top-level JSON array must contain only objects or null values.',
        );
      }

      _inferObjectClassFromMany(className, objects, collector, path: r'$');
    default:
      throw const Json2FreezedException(
        'Top-level JSON must be an object or an array of objects.',
      );
  }
}

void _inferObjectClass(
  String className,
  Map<String, Object?> map,
  _ClassCollector collector, {
  required String path,
}) {
  _inferObjectClassFromMany(className, [map], collector, path: path);
}

void _inferObjectClassFromMany(
  String className,
  List<Map<String, Object?>> objects,
  _ClassCollector collector, {
  required String path,
}) {
  final fields = <FreezedField>[];

  for (final object in objects) {
    for (final entry in object.entries) {
      final jsonKey = entry.key;
      final nextField = FreezedField(
        jsonKey: jsonKey,
        dartName: toLowerCamelCase(jsonKey),
        type: _inferType(
          jsonKey: jsonKey,
          value: entry.value,
          collector: collector,
          parentClassName: className,
          path: path,
        ),
      );

      final existingIndex = fields.indexWhere(
        (field) => field.jsonKey == jsonKey,
      );
      if (existingIndex == -1) {
        fields.add(nextField);
      } else {
        fields[existingIndex] = fields[existingIndex].copyWith(
          type: _mergeTypes(fields[existingIndex].type, nextField.type),
        );
      }
    }
  }

  collector.upsert(FreezedClass(name: className, fields: fields));
}

DartType _inferType({
  required String jsonKey,
  required Object? value,
  required _ClassCollector collector,
  required String parentClassName,
  required String path,
}) {
  return switch (value) {
    null => ScalarDartType.dynamic,
    bool() => ScalarDartType.boolean,
    int() => ScalarDartType.integer,
    double() => ScalarDartType.double,
    String() =>
      _looksLikeDateTime(value)
          ? ScalarDartType.dateTime
          : ScalarDartType.string,
    Map<String, Object?> map => () {
      final className = collector.classNameFor(
        path: '$path.$jsonKey',
        preferredName: toPascalCase(jsonKey),
        fallbackPrefix: parentClassName,
      );
      _inferObjectClass(className, map, collector, path: '$path.$jsonKey');
      return ObjectDartType(className);
    }(),
    List<Object?> items => ListDartType(
      _inferArrayType(
        jsonKey: jsonKey,
        items: items,
        collector: collector,
        parentClassName: parentClassName,
        path: '$path.$jsonKey[]',
      ),
      itemNullable: items.any((item) => item == null),
    ),
    _ => ScalarDartType.dynamic,
  };
}

DartType _inferArrayType({
  required String jsonKey,
  required List<Object?> items,
  required _ClassCollector collector,
  required String parentClassName,
  required String path,
}) {
  final nonNullItems = items.where((item) => item != null).toList();
  if (nonNullItems.isEmpty) {
    return ScalarDartType.dynamic;
  }

  final objectItems = nonNullItems.whereType<Map<String, Object?>>().toList();
  if (objectItems.length == nonNullItems.length) {
    final className = collector.classNameFor(
      path: path,
      preferredName: toPascalCase(jsonKey),
      fallbackPrefix: parentClassName,
    );
    _inferObjectClassFromMany(className, objectItems, collector, path: path);
    return ObjectDartType(className);
  }

  var inferred = ScalarDartType.dynamic as DartType;
  for (final item in nonNullItems) {
    inferred = _mergeTypes(
      inferred,
      _inferType(
        jsonKey: jsonKey,
        value: item,
        collector: collector,
        parentClassName: parentClassName,
        path: path,
      ),
    );
  }
  return inferred;
}

DartType _mergeTypes(DartType left, DartType right) {
  if (left == ScalarDartType.dynamic) return right;
  if (right == ScalarDartType.dynamic) return left;
  if (left == ScalarDartType.double && right == ScalarDartType.integer) {
    return left;
  }
  if (left == ScalarDartType.integer && right == ScalarDartType.double) {
    return right;
  }
  if (left is ListDartType && right is ListDartType) {
    return ListDartType(
      _mergeTypes(left.itemType, right.itemType),
      itemNullable: left.itemNullable || right.itemNullable,
    );
  }
  if (left == right) return left;
  return ScalarDartType.dynamic;
}

bool _looksLikeDateTime(String value) {
  if (value.length < 10 ||
      value.codeUnitAt(4) != 45 ||
      value.codeUnitAt(7) != 45) {
    return false;
  }
  return DateTime.tryParse(value) != null;
}

final class _ClassCollector {
  final List<FreezedClass> _classes = [];
  final Map<String, String> _classNamesByPath = {};
  final Set<String> _usedClassNames = {};

  List<FreezedClass> get classes => List.unmodifiable(_classes);

  String classNameFor({
    required String path,
    required String preferredName,
    required String fallbackPrefix,
  }) {
    final existing = _classNamesByPath[path];
    if (existing != null) {
      return existing;
    }

    final fallback = _safeClassName('${fallbackPrefix}Value');
    final preferred = _safeClassName(preferredName, fallback: '');
    final base = preferred.isEmpty ? fallback : preferred;
    final contextual = _safeClassName('$fallbackPrefix$base', fallback: base);

    if (_usedClassNames.add(base)) {
      _classNamesByPath[path] = base;
      return base;
    }

    if (preferred.isNotEmpty &&
        contextual != base &&
        _usedClassNames.add(contextual)) {
      _classNamesByPath[path] = contextual;
      return contextual;
    }

    var index = 2;
    while (!_usedClassNames.add('$base$index')) {
      index++;
    }
    final name = '$base$index';
    _classNamesByPath[path] = name;
    return name;
  }

  void upsert(FreezedClass newClass) {
    final classIndex = _classes.indexWhere(
      (classDef) => classDef.name == newClass.name,
    );
    if (classIndex == -1) {
      _classes.add(newClass);
      return;
    }

    final existing = _classes[classIndex];
    final fields = [...existing.fields];
    for (final newField in newClass.fields) {
      final fieldIndex = fields.indexWhere(
        (field) => field.jsonKey == newField.jsonKey,
      );
      if (fieldIndex == -1) {
        fields.add(newField);
      } else {
        fields[fieldIndex] = fields[fieldIndex].copyWith(
          type: _mergeTypes(fields[fieldIndex].type, newField.type),
        );
      }
    }
    _classes[classIndex] = existing.copyWith(fields: fields);
  }

  void moveToFront(String className) {
    final index = _classes.indexWhere((classDef) => classDef.name == className);
    if (index == -1) {
      return;
    }

    final root = _classes.removeAt(index);
    _classes.insert(0, root);
  }
}

String _safeClassName(String input, {String fallback = 'Value'}) {
  final name = toPascalCase(input);
  if (name.isEmpty) {
    return fallback;
  }
  if (_reservedClassNames.contains(name)) {
    return '${name}Model';
  }
  return name;
}

const _reservedClassNames = {
  'BigInt',
  'DateTime',
  'Duration',
  'Enum',
  'Function',
  'Future',
  'Iterable',
  'List',
  'Map',
  'Never',
  'Null',
  'Object',
  'Pattern',
  'Record',
  'RegExp',
  'Set',
  'StackTrace',
  'Stream',
  'String',
  'Symbol',
  'Type',
  'Uri',
};
