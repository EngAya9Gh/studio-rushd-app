import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:rushd_studio/features/pricing/domain/entities/price_list.dart';
import 'package:rushd_studio/features/pricing/domain/usecases/get_prices.dart';

enum PricesStatus { loading, ready, unavailable }

class CreateState extends Equatable {
  const CreateState({this.status = PricesStatus.loading, this.prices});

  final PricesStatus status;
  final PriceList? prices;

  @override
  List<Object?> get props => [status, prices];
}

/// The Create screen lists every tool at once; only the price badges wait
/// for the server. Without prices the tools still open.
@injectable
class CreateCubit extends Cubit<CreateState> {
  CreateCubit(this._getPrices) : super(const CreateState());

  final GetPrices _getPrices;

  Future<void> loadPrices() async {
    final result = await _getPrices();
    if (isClosed) return;
    emit(
      result.fold(
        onErr: (_) => const CreateState(status: PricesStatus.unavailable),
        onOk: (prices) =>
            CreateState(status: PricesStatus.ready, prices: prices),
      ),
    );
  }
}
