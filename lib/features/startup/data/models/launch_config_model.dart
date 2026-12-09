import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:rushd_studio/core/utils/app_version.dart';
import 'package:rushd_studio/core/utils/json_converters.dart';
import 'package:rushd_studio/features/startup/domain/entities/launch_config.dart';

part 'launch_config_model.freezed.dart';
part 'launch_config_model.g.dart';

/// `GET /app/config`. Missing fields fall back to safe defaults, so a
/// settings change on the server can't stop the app from starting.
@freezed
abstract class LaunchConfigModel with _$LaunchConfigModel {
  const factory LaunchConfigModel({
    @ApiDateTimeConverter() required DateTime serverTime,
    @Default({}) Map<String, VersionPolicyModel> appVersions,
    @Default(SignInMethodsModel()) SignInMethodsModel signIn,
    @Default(PurchasesModel()) PurchasesModel purchases,
    @Default(0) int welcomeCredits,
    @Default(AccountDeletionModel()) AccountDeletionModel accountDeletion,
    @Default(LinksModel()) LinksModel links,
  }) = _LaunchConfigModel;

  const LaunchConfigModel._();

  factory LaunchConfigModel.fromJson(Map<String, dynamic> json) =>
      _$LaunchConfigModelFromJson(json);

  LaunchConfig toEntity() => LaunchConfig(
    serverTime: serverTime,
    versions: {
      for (final MapEntry(:key, :value) in appVersions.entries)
        key: VersionPolicy(
          min: AppVersion.tryParse(value.min),
          latest: AppVersion.tryParse(value.latest),
        ),
    },
    signIn: SignInMethods(
      email: signIn.email,
      google: signIn.google,
      apple: signIn.apple,
    ),
    purchases: PurchaseOptions(
      appStore: purchases.apple.enabled,
      web: purchases.web.enabled,
    ),
    welcomeCredits: welcomeCredits,
    accountDeletionGraceDays: accountDeletion.graceDays,
    links: AppLinks(
      site: links.site,
      support: links.support,
      deleteAccount: links.deleteAccount,
      privacy: links.privacy,
      terms: links.terms,
    ),
  );
}

@freezed
abstract class VersionPolicyModel with _$VersionPolicyModel {
  const factory VersionPolicyModel({
    @Default('') String min,
    @Default('') String latest,
  }) = _VersionPolicyModel;

  factory VersionPolicyModel.fromJson(Map<String, dynamic> json) =>
      _$VersionPolicyModelFromJson(json);
}

@freezed
abstract class SignInMethodsModel with _$SignInMethodsModel {
  const factory SignInMethodsModel({
    @Default(true) bool email,
    @Default(false) bool google,
    @Default(false) bool apple,
  }) = _SignInMethodsModel;

  factory SignInMethodsModel.fromJson(Map<String, dynamic> json) =>
      _$SignInMethodsModelFromJson(json);
}

@freezed
abstract class PurchasesModel with _$PurchasesModel {
  const factory PurchasesModel({
    @Default(StoreOptionModel()) StoreOptionModel apple,
    @Default(StoreOptionModel()) StoreOptionModel web,
  }) = _PurchasesModel;

  factory PurchasesModel.fromJson(Map<String, dynamic> json) =>
      _$PurchasesModelFromJson(json);
}

@freezed
abstract class StoreOptionModel with _$StoreOptionModel {
  const factory StoreOptionModel({@Default(false) bool enabled}) =
      _StoreOptionModel;

  factory StoreOptionModel.fromJson(Map<String, dynamic> json) =>
      _$StoreOptionModelFromJson(json);
}

@freezed
abstract class AccountDeletionModel with _$AccountDeletionModel {
  const factory AccountDeletionModel({@Default(30) int graceDays}) =
      _AccountDeletionModel;

  factory AccountDeletionModel.fromJson(Map<String, dynamic> json) =>
      _$AccountDeletionModelFromJson(json);
}

@freezed
abstract class LinksModel with _$LinksModel {
  const factory LinksModel({
    @Default('') String site,
    @Default('') String support,
    @Default('') String deleteAccount,
    String? privacy,
    String? terms,
  }) = _LinksModel;

  factory LinksModel.fromJson(Map<String, dynamic> json) =>
      _$LinksModelFromJson(json);
}
