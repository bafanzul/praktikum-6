import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProductsNotifier extends AsyncNotifier<List<String>> {
  ProductsNotifier({this.shouldFail});

  final bool Function()? shouldFail;

  @override
  Future<List<String>> build() async {
    await Future<void>.delayed(const Duration(seconds: 2));
    if (shouldFail?.call() ?? false) {
      throw Exception('Gagal terhubung ke server');
    }
    return const ['Keyboard', 'Mouse', 'Monitor'];
  }

  Future<void> refresh() async {
    if (state.isLoading) return;
    state = const AsyncLoading();
    final result = await AsyncValue.guard(() async {
      await Future<void>.delayed(const Duration(seconds: 1));
      return const ['Keyboard', 'Mouse', 'Monitor', 'Headset'];
    });
    if (ref.mounted) state = result;
  }
}

final AsyncNotifierProvider<ProductsNotifier, List<String>> productsProvider =
    AsyncNotifierProvider(ProductsNotifier.new, retry: (_, _) => null);
