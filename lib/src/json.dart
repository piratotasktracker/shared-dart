/// Reads a list of JSON objects, tolerating a missing key.
List<T> readList<T>(Object? value, T Function(Map<String, dynamic> json) fromJson) => [
      for (final item in value as List? ?? const []) fromJson((item as Map).cast<String, dynamic>()),
    ];

/// Ids travel as strings; Postgres-backed responses may still produce ints.
String readId(Object? value) => switch (value) {
      String id => id,
      int id => '$id',
      _ => throw FormatException('Invalid id: $value'),
    };

String? readOptionalId(Object? value) => value == null ? null : readId(value);
