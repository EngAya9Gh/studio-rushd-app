import 'package:equatable/equatable.dart';

class User extends Equatable {
  const User({
    required this.id,
    required this.email,
    required this.name,
    required this.credits,
    this.defaultThemeKey,
  });

  final int id;
  final String email;
  final String name;

  /// Prices can be fractional (voice-over is 2.25 per 1,000 characters).
  final num credits;

  /// The brand used by default for everything the user makes.
  final String? defaultThemeKey;

  @override
  List<Object?> get props => [id, email, name, credits, defaultThemeKey];
}
