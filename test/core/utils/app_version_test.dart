import 'package:flutter_test/flutter_test.dart';
import 'package:rushd_studio/core/utils/app_version.dart';

void main() {
  test('ignores the build suffix and fills missing parts', () {
    expect(AppVersion.tryParse('1.2.0+45'), const AppVersion(1, 2, 0));
    expect(AppVersion.tryParse('1.2'), const AppVersion(1, 2, 0));
  });

  test('reads "" (not set) and malformed values as null', () {
    expect(AppVersion.tryParse(''), isNull);
    expect(AppVersion.tryParse(null), isNull);
    expect(AppVersion.tryParse('1.x.0'), isNull);
    expect(AppVersion.tryParse('1.2.3.4'), isNull);
  });

  test('compares numerically, not as text', () {
    expect(const AppVersion(1, 10, 0) < const AppVersion(1, 9, 0), isFalse);
    expect(const AppVersion(1, 0, 9) < const AppVersion(1, 1, 0), isTrue);
  });
}
