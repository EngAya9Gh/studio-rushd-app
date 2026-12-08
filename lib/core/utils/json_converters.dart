import 'package:json_annotation/json_annotation.dart';

/// API times are ISO 8601 in UTC, but some arrive without a zone suffix:
/// read those as UTC too. Use on `DateTime` fields of response models.
/// (Date-only values such as `"2026-12-08"` are not times: keep them as
/// strings or parse them separately.)
class ApiDateTimeConverter implements JsonConverter<DateTime, String> {
  const ApiDateTimeConverter();

  static final _zoneSuffix = RegExp(
    r'(Z|[+-]\d{2}:?\d{2})$',
    caseSensitive: false,
  );

  @override
  DateTime fromJson(String json) =>
      DateTime.parse(_zoneSuffix.hasMatch(json) ? json : '${json}Z');

  @override
  String toJson(DateTime object) => object.toUtc().toIso8601String();
}
