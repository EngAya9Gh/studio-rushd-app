import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:rushd_studio/features/library/domain/entities/library_item.dart';
import 'package:rushd_studio/features/library/presentation/widgets/work_labels.dart';
import 'package:rushd_studio/l10n/gen/app_localizations.dart';

void main() {
  final ar = lookupAppLocalizations(const Locale('ar'));
  final now = DateTime(2026, 12, 9, 15);

  setUpAll(() async {
    await initializeDateFormatting('ar');
    DateFormat.useNativeDigitsByDefaultFor('ar', false);
  });

  LibraryItem item(
    DateTime createdAt, {
    WorkKind kind = WorkKind.deck,
    int? count,
    Duration? duration,
  }) => LibraryItem(
    kind: kind,
    id: 1,
    title: 'x',
    state: WorkState.ready,
    createdAt: createdAt,
    count: count,
    duration: duration,
  );

  test('today and yesterday, then the date in Latin digits', () {
    expect(
      item(DateTime(2026, 12, 9, 8), count: 10).subtitle(ar, now: now),
      'اليوم · 10 شرائح',
    );
    expect(item(DateTime(2026, 12, 8, 23)).subtitle(ar, now: now), 'أمس');
    expect(item(DateTime(2026, 11, 27)).subtitle(ar, now: now), '27 نوفمبر');
    expect(
      item(DateTime(2025, 11, 27)).subtitle(ar, now: now),
      '27 نوفمبر 2025',
    );
  });

  test('what each kind holds, with Arabic agreement', () {
    final day = DateTime(2026, 11, 25);
    expect(
      item(day, kind: WorkKind.film, count: 6).subtitle(ar, now: now),
      '25 نوفمبر · 6 مشاهد',
    );
    expect(
      item(day, kind: WorkKind.plan, count: 30).subtitle(ar, now: now),
      '25 نوفمبر · 30 منشوراً',
    );
    expect(
      item(day, kind: WorkKind.shoot, count: 2).subtitle(ar, now: now),
      '25 نوفمبر · صورتان',
    );
    expect(
      item(
        day,
        kind: WorkKind.video,
        duration: const Duration(seconds: 48),
      ).subtitle(ar, now: now),
      '25 نوفمبر · 0:48',
    );
  });
}
