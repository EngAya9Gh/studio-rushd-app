import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:rushd_studio/features/auth/domain/entities/user.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

/// `user` in the sign-in answer, `GET /me` and `GET /home`.
@freezed
abstract class UserModel with _$UserModel {
  const factory UserModel({
    required int id,
    required String email,
    @Default('') String name,
    @Default(0) num credits,
    String? defaultThemeKey,
  }) = _UserModel;

  const UserModel._();

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  User toEntity() => User(
    id: id,
    email: email,
    name: name,
    credits: credits,
    defaultThemeKey: defaultThemeKey,
  );
}
