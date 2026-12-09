import 'package:flutter_test/flutter_test.dart';
import 'package:rushd_studio/features/home/data/models/home_model.dart';

import '../../../helpers/home_fixtures.dart';

void main() {
  test('reads the home answer', () {
    final home = HomeModel.fromJson(homeAnswer).toEntity();

    expect(home.credits, 120);
    expect(home.displayName, 'Qahwa House');
    expect(home.brand?.logoUrl, '/api/v1/themes/12/logo?mt=abc');
    expect(home.todayPost?.topic, 'قهوة الصباح بنكهة الهيل');
    expect(home.todayPost?.isReady, isTrue);
  });

  test('without a brand or a post for today', () {
    final home = HomeModel.fromJson({
      ...homeAnswer,
      'brand': null,
      'today_post': null,
    }).toEntity();

    expect(home.brand, isNull);
    expect(home.todayPost, isNull);
    expect(home.displayName, 'Sara');
  });
}
