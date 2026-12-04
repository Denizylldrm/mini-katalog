import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog/main.dart';

void main() {
  testWidgets('Katalog, arama, detay, geri dönüş ve sepet', (tester) async {
    tester.view.physicalSize = const Size(420, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const CatalogApp());
    await tester.runAsync(() async {
      await Future<void>.delayed(const Duration(milliseconds: 250));
    });
    await tester.pumpAndSettle();
    expect(find.text('Ürünler (20)'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'zzzz');
    await tester.pumpAndSettle();
    expect(find.textContaining('eşleşen ürün'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'iPhone 15 Pro');
    await tester.pumpAndSettle();
    expect(find.text('Ürünler (1)'), findsOneWidget);
    await tester.tap(find.byType(Card).first);
    await tester.pumpAndSettle();
    expect(find.text('Ürün detayı'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    for (var i = 0; i < 2; i++) {
      await tester.tap(find.byType(Card).first);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Sepete ekle'));
      await tester.pumpAndSettle();
    }
    await tester.tap(find.byTooltip('Sepetim'));
    await tester.pumpAndSettle();
    expect(find.text('2 adet'), findsOneWidget);
  });
}

