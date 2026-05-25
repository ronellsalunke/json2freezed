import 'package:json2freezed_example/example.dart';

void main() {
  final metro = MetroDataModel.fromJson({
    'city': 'Mumbai',
    'metroLines': [
      {
        'name': 'Mumbai Metro One',
        'whatsappNumber': '+919670008889',
        'route': 'Versova - Ghatkopar',
        'line': 'Blue Line (Line 1)',
        'color': 'blue',
      },
    ],
  });

  print(metro.city);
}
