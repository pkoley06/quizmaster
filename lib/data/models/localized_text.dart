/// Text that exists in several languages. JSON may be a plain string
/// (language-neutral, e.g. code terms) or a map like {"en": "..", "hi": ".."}.
class LocalizedText {
  const LocalizedText(this.values);

  final Map<String, String> values;

  factory LocalizedText.fromJson(Object? json) {
    if (json is String) return LocalizedText({'en': json});
    final map = (json as Map).map((k, v) => MapEntry(k as String, v as String));
    return LocalizedText(map);
  }

  /// Returns the text for [languageCode], falling back to English.
  String resolve(String languageCode) =>
      values[languageCode] ?? values['en'] ?? values.values.first;

  Object toJson() => values;
}
