import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'pages/todo_page.dart';
import 'providers/products_provider.dart';

void main() {
  // Opsi praktikum gagal sekali, sehingga tombol retry dapat diuji berulang
  // dengan membuka ulang aplikasi. Pada mode normal, Produk langsung sukses.
  var failNext = const bool.fromEnvironment('PRODUCTS_FAIL_ONCE');
  runApp(
    ProviderScope(
      overrides: [
        if (failNext)
          productsProvider.overrideWith(
            () => ProductsNotifier(
              shouldFail: () {
                final fail = failNext;
                failNext = false;
                return fail;
              },
            ),
          ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Week 3 - ToDo',
    theme: ThemeData(
      colorSchemeSeed: Colors.teal,
      scaffoldBackgroundColor: const Color(0xFFF4FAF8),
      appBarTheme: const AppBarTheme(backgroundColor: Color(0xFFD9F1EA)),
      inputDecorationTheme: const InputDecorationTheme(
        border: OutlineInputBorder(),
      ),
    ),
    home: const TodoPage(),
  );
}
