# json2freezed

`json2freezed` is a Dart CLI for generating Dart `freezed` models from a class name and a JSON sample.

## Install

```sh
dart pub global activate json2freezed
```

Generated files use `freezed_annotation` and `json_annotation`, and should be
used in a project configured with `freezed`, `json_serializable`, and
`build_runner`.

For a Dart project that will compile the generated models:

```sh
dart pub add freezed_annotation json_annotation
dart pub add dev:build_runner dev:freezed dev:json_serializable
```

For a Flutter project:

```sh
flutter pub add freezed_annotation json_annotation
flutter pub add dev:build_runner dev:freezed dev:json_serializable
```

## Install For Local Development

```sh
dart pub get
dart pub global activate --source path .
```

## Usage

Generate from a JSON file:

```sh
json2freezed <ClassName> <json-file> [path]
```

The equivalent flag-based form is:

```sh
json2freezed <ClassName> --json-file <file> [--path <dir>] [--overwrite]
```

Generate from an inline JSON string:

```sh
json2freezed <ClassName> --json '<json>' [--path <dir>]
```

Generate from standard input when neither `--json` nor `--json-file` is provided:

```sh
cat response.json | json2freezed <ClassName> [--path <dir>]
```

## Options

- `<ClassName>`: Name of the root Dart class to generate. The class name is normalized to `PascalCase`.
- `<json-file>`: Reads the JSON sample from a file.
- `[path]`: Writes output into the target directory. If omitted, output is written to the current directory.
- `--json-file <file>`: Reads the JSON sample from a file instead of the positional file argument.
- `--json '<json>'`: Reads the JSON sample from an inline string.
- `--path <dir>`: Writes output into the target directory instead of the positional path argument.
- `--overwrite`: Replaces an existing generated file.

## Output Naming

The generated Dart class uses `PascalCase`.

The generated file uses `snake_case` with a `.dart` extension. For example:

```sh
json2freezed MetroDataModel response.json lib/models
```

writes:

```text
lib/models/metro_data_model.dart
```

## Generated Model Style

Generated files are expected to include:

- `freezed_annotation` import
- `.freezed.dart` and `.g.dart` `part` declarations
- nullable constructor fields with `@JsonKey(name: ...)`
- nested `@freezed` classes for nested objects and arrays of objects

Run the normal build step in the consuming Dart or Flutter project after generation:

```sh
dart run build_runner build --delete-conflicting-outputs
```
