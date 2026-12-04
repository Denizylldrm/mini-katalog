import 'dart:convert';
import 'package:flutter/material.dart';
import 'models/product.dart';
import 'screens/catalog.dart';

void main() => runApp(const CatalogApp());

class CatalogApp extends StatelessWidget {
  const CatalogApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Mini Katalog',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      colorSchemeSeed: const Color(0xff245649),
      scaffoldBackgroundColor: const Color(0xfff7f8f5),
      useMaterial3: true,
    ),
    home: const CatalogLoader(),
  );
}

class CatalogLoader extends StatefulWidget {
  const CatalogLoader({super.key});
  @override
  State<CatalogLoader> createState() => _CatalogLoaderState();
}

class _CatalogLoaderState extends State<CatalogLoader> {
  late Future<List<Product>> products;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    products = DefaultAssetBundle.of(context)
        .loadString('assets/products.json')
        .then(
          (text) => (jsonDecode(text)['data'] as List)
              .map((item) => Product.fromJson(item))
              .toList(),
        );
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<List<Product>>(
    future: products,
    builder: (context, snapshot) {
      if (snapshot.hasData) return Catalog(products: snapshot.data!);
      return Scaffold(
        body: Center(
          child: snapshot.hasError
              ? const Text('Katalog verileri okunamadı.')
              : const CircularProgressIndicator(),
        ),
      );
    },
  );
}

