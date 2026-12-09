import 'package:flutter_test/flutter_test.dart';
import 'package:rushd_studio/core/error/result.dart';
import 'package:rushd_studio/features/pricing/data/datasources/pricing_remote_data_source.dart';
import 'package:rushd_studio/features/pricing/data/repositories/pricing_repository_impl.dart';

import '../../../helpers/price_fixtures.dart';

class _CountingRemote implements PricingRemoteDataSource {
  int calls = 0;

  @override
  Future<Map<String, dynamic>> fetch() async {
    calls++;
    return pricesAnswer;
  }
}

void main() {
  var now = DateTime.utc(2026, 12, 9, 10);
  late _CountingRemote remote;
  late PricingRepositoryImpl repository;

  setUp(() {
    now = DateTime.utc(2026, 12, 9, 10);
    remote = _CountingRemote();
    repository = PricingRepositoryImpl(remote, now: () => now);
  });

  test('reuses prices for five minutes', () async {
    await repository.fetch();
    now = now.add(const Duration(minutes: 4));
    final second = await repository.fetch();

    expect(second, Ok(samplePrices));
    expect(remote.calls, 1);
  });

  test('asks the server again after five minutes, or on refresh', () async {
    await repository.fetch();
    await repository.fetch(refresh: true);
    now = now.add(const Duration(minutes: 6));
    await repository.fetch();

    expect(remote.calls, 3);
  });
}
