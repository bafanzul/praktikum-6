import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:week3_todo/providers/stats_provider.dart';

void main() {
  test('mulai dari loading lalu mengirim tiga item immutable', () async {
    final container = ProviderContainer.test(
      overrides: [
        statsProvider.overrideWith(
          () => StatsNotifier(sample: () => 0.3, delay: Duration.zero),
        ),
      ],
    );

    expect(container.read(statsProvider), isA<AsyncLoading<List<String>>>());
    final items = await container.read(statsProvider.future);
    expect(items, ['Total tugas: 8', 'Selesai: 5', 'Belum selesai: 3']);
    expect(() => items.add('baru'), throwsUnsupportedError);
    expect(container.read(statsProvider), isA<AsyncData<List<String>>>());
  });

  test(
    'sampel di bawah 30% gagal dan invalidasi menjalankan ulang build',
    () async {
      final samples = [0.29, 0.8].iterator;
      final container = ProviderContainer.test(
        overrides: [
          statsProvider.overrideWith(
            () => StatsNotifier(
              sample: () {
                samples.moveNext();
                return samples.current;
              },
              delay: Duration.zero,
            ),
          ),
        ],
      );

      await expectLater(
        container.read(statsProvider.future),
        throwsA(
          isA<Exception>().having(
            (error) => error.toString(),
            'pesan',
            contains('Gagal memuat statistik'),
          ),
        ),
      );
      expect(container.read(statsProvider), isA<AsyncError<List<String>>>());

      container.invalidate(statsProvider);
      expect(container.read(statsProvider).isLoading, isTrue);
      expect(await container.read(statsProvider.future), hasLength(3));
    },
  );
}
