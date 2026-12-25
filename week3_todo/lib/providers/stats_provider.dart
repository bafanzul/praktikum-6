import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';

class StatsNotifier extends AsyncNotifier<List<String>> {
  // Produksi memakai acak dan dua detik. Unit test menyuntikkan nilai tetap.
  StatsNotifier({
    double Function()? sample,
    this.delay = const Duration(seconds: 2),
  }) : _sample = sample ?? Random().nextDouble;

  final double Function() _sample;
  final Duration delay;

  @override
  Future<List<String>> build() async {
    await Future<void>.delayed(delay);
    if (_sample() < 0.3) throw Exception('Gagal memuat statistik');

    // Snapshot tetap dengan tiga entri contoh dari simulasi server.
    return const ['Total tugas: 8', 'Selesai: 5', 'Belum selesai: 3'];
  }
}

// Matikan retry otomatis agar kegagalan terlihat sampai pengguna mencoba lagi.
final AsyncNotifierProvider<StatsNotifier, List<String>> statsProvider =
    AsyncNotifierProvider(StatsNotifier.new, retry: (_, _) => null);
