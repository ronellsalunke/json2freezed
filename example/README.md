# json2freezed example

This example consumes `json2freezed` through `build_runner`, which is the
preferred integration path.

Install dependencies:

```sh
dart pub get
```

Generate models:

```sh
dart run build_runner build
```

The sample JSON file at `assets/metro_data_model.json` generates:

```text
lib/models/metro_data_model.dart
```

`freezed_annotation` and `json_annotation` are regular dependencies because the
generated Dart source imports them. `json2freezed`, `build_runner`, `freezed`,
and `json_serializable` are dev dependencies because they only run during code
generation.
