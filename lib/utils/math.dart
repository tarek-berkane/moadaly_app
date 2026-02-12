double roundTo(double value, int fractionalDigits) {
  // We convert the number to a string with a fixed precision,
  // then parse it back into a double.
  return double.parse(value.toStringAsFixed(fractionalDigits));
}
