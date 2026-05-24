/// An error raised when JSON input cannot be converted into a valid Freezed
/// model.
class Json2FreezedException implements Exception {
  /// Creates an exception with a human-readable [message].
  const Json2FreezedException(this.message);

  /// A human-readable description of the generation failure.
  final String message;

  @override
  String toString() => message;
}
