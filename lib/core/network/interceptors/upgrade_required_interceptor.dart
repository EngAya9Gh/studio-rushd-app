import 'package:dio/dio.dart';
import 'package:rushd_studio/core/error/api_error_code.dart';
import 'package:rushd_studio/core/error/dio_exception_mapper.dart';
import 'package:rushd_studio/core/error/failure.dart';
import 'package:rushd_studio/core/network/api_events.dart';

/// 426 `upgrade_required` can come from any call: tell the app to show the
/// blocking update screen.
class UpgradeRequiredInterceptor extends Interceptor {
  UpgradeRequiredInterceptor(this._events);

  final ApiEvents _events;

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.toFailure() case ApiFailure(
      code: ApiErrorCode.upgradeRequired,
      :final minVersion,
    )) {
      _events.add(UpgradeRequired(minVersion: minVersion));
    }
    handler.next(err);
  }
}
