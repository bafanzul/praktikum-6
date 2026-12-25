# Draf awal Codex

Draf ini disimpan sebelum revisi verifikasi. Kode aplikasi yang dipakai ada di `week3_todo/lib/`.

```dart
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Simulasikan respons dari server setelah dua detik.
class StatsNotifier extends AsyncNotifier<List<String>> {
  @override
  Future<List<String>> build() async {
    await Future<void>.delayed(const Duration(seconds: 2));
    if (Random().nextDouble() < 0.3) {
      throw Exception('Gagal memuat statistik');
    }
    return const ['Total tugas: 8', 'Selesai: 5', 'Belum selesai: 3'];
  }
}

// Daftarkan notifier agar state bisa diamati dari UI.
final statsProvider = AsyncNotifierProvider<StatsNotifier, List<String>>(
  StatsNotifier.new,
);

// Tampilkan satu cabang UI untuk setiap kondisi AsyncValue.
class StatsPage extends ConsumerWidget {
  const StatsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(statsProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Statistik')),
      body: stats.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, _) => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('$error'),
              TextButton(
                onPressed: () => ref.invalidate(statsProvider),
                child: const Text('Coba lagi'),
              ),
            ],
          ),
        ),
        data: (items) => ListView(
          children: [for (final item in items) ListTile(title: Text(item))],
        ),
      ),
    );
  }
}
```

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:week3_todo/pages/stats_page.dart';

void main() {
  // Periksa jumlah item ketika simulasi berhasil.
  test('statistik berisi tiga item', () async {
    final container = ProviderContainer.test();
    final result = await container.read(statsProvider.future);
    expect(result, hasLength(3));
  });
}
```
