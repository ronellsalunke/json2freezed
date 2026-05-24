import 'dart_keywords.dart';

String toPascalCase(String input) {
  final words = splitWords(input);
  final output =
      words.map((word) {
        final lower = word.toLowerCase();
        return lower[0].toUpperCase() + lower.substring(1);
      }).join();

  if (output.isNotEmpty && isDigit(output.codeUnitAt(0))) {
    return 'Value$output';
  }
  return output;
}

String toLowerCamelCase(String input) {
  final pascal = toPascalCase(input);
  if (pascal.isEmpty) {
    return 'value';
  }

  var output = pascal[0].toLowerCase() + pascal.substring(1);
  if (isDigit(output.codeUnitAt(0))) {
    output = 'value$output';
  }
  if (isDartKeyword(output)) {
    output = '${output}_';
  }
  return output;
}

String toSnakeCase(String input) {
  final words = splitWords(input);
  if (words.isEmpty) {
    return 'model';
  }
  return words.map((word) => word.toLowerCase()).join('_');
}

List<String> splitWords(String input) {
  final words = <String>[];
  final current = StringBuffer();
  var previousWasLowerOrDigit = false;

  for (final codeUnit in input.codeUnits) {
    if (!isAsciiAlphaNumeric(codeUnit)) {
      _flushCurrentWord(current, words);
      previousWasLowerOrDigit = false;
      continue;
    }

    if (isUppercaseAsciiLetter(codeUnit) &&
        previousWasLowerOrDigit &&
        current.isNotEmpty) {
      _flushCurrentWord(current, words);
    }

    current.writeCharCode(codeUnit);
    previousWasLowerOrDigit =
        isLowercaseAsciiLetter(codeUnit) || isDigit(codeUnit);
  }

  _flushCurrentWord(current, words);
  return words;
}

void _flushCurrentWord(StringBuffer current, List<String> words) {
  if (current.isEmpty) {
    return;
  }
  words.add(current.toString());
  current.clear();
}

bool isAsciiAlphaNumeric(int codeUnit) {
  return isUppercaseAsciiLetter(codeUnit) ||
      isLowercaseAsciiLetter(codeUnit) ||
      isDigit(codeUnit);
}

bool isUppercaseAsciiLetter(int codeUnit) => codeUnit >= 65 && codeUnit <= 90;

bool isLowercaseAsciiLetter(int codeUnit) => codeUnit >= 97 && codeUnit <= 122;

bool isDigit(int codeUnit) => codeUnit >= 48 && codeUnit <= 57;
