import 'package:flutter/foundation.dart';

/// A `major.minor.patch` version, compared the way the API does: a build
/// suffix after `+` is ignored (`1.2.0+45` is `1.2.0`).
@immutable
class AppVersion implements Comparable<AppVersion> {
  const AppVersion(this.major, this.minor, this.patch);

  /// Null for an empty value (the API's "not set") or one it can't read.
  static AppVersion? tryParse(String? value) {
    final core = (value ?? '').split('+').first.trim();
    if (core.isEmpty) return null;
    final parts = core.split('.').map(int.tryParse).toList();
    if (parts.length > 3 || parts.contains(null)) return null;
    final numbers = [...parts.cast<int>(), 0, 0];
    return AppVersion(numbers[0], numbers[1], numbers[2]);
  }

  final int major;
  final int minor;
  final int patch;

  @override
  int compareTo(AppVersion other) => major != other.major
      ? major.compareTo(other.major)
      : minor != other.minor
      ? minor.compareTo(other.minor)
      : patch.compareTo(other.patch);

  bool operator <(AppVersion other) => compareTo(other) < 0;

  @override
  bool operator ==(Object other) =>
      other is AppVersion && compareTo(other) == 0;

  @override
  int get hashCode => Object.hash(major, minor, patch);

  @override
  String toString() => '$major.$minor.$patch';
}
