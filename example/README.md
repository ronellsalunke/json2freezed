# Example

Given `response.json`:

```json
{
  "id": 1,
  "name": "Mumbai",
  "lines": [
    {
      "name": "Blue Line",
      "openedAt": "2014-06-08"
    }
  ]
}
```

Generate a model into `lib/models`:

```sh
json2freezed MetroDataModel response.json lib/models
```

The command writes `lib/models/metro_data_model.dart` with a root
`MetroDataModel` class and a nested `Lines` class.

Then run code generation in the consuming project:

```sh
dart run build_runner build --delete-conflicting-outputs
```
