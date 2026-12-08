import 'package:flutter_test/flutter_test.dart';
import 'package:rushd_studio/core/utils/json_converters.dart';

void main() {
  const converter = ApiDateTimeConverter();

  test('reads times without a zone suffix as UTC', () {
    expect(
      converter.fromJson('2026-12-03T10:06:16'),
      DateTime.utc(2026, 12, 3, 10, 6, 16),
    );
  });

  test('keeps times that carry a zone', () {
    expect(
      converter.fromJson('2026-12-03T10:06:16Z'),
      DateTime.utc(2026, 12, 3, 10, 6, 16),
    );
    expect(
      converter.fromJson('2026-12-03T13:06:16+03:00'),
      DateTime.utc(2026, 12, 3, 10, 6, 16),
    );
  });

  test('writes UTC ISO 8601', () {
    expect(
      converter.toJson(DateTime.utc(2026, 12, 3, 10)),
      '2026-12-03T10:00:00.000Z',
    );
  });
}
