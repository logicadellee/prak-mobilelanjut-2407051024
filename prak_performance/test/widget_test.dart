
import 'package:flutter_test/flutter_test.dart';
import 'package:prak_performance/models/product_item.dart';

void main() {
  test('Generator menghasilkan 500 produk', () {
    final products = generateDummyProducts(500);

    expect(products.length, 500);
    expect(products.first.id, 1);
    expect(products.first.price, 50000);
    expect(products.last.id, 500);
  });

  test('Produk dapat diurutkan berdasarkan harga', () {
    final products = generateDummyProducts(500)
      ..sort((a, b) => a.price.compareTo(b.price));

    for (int i = 1; i < products.length; i++) {
      expect(
        products[i].price,
        greaterThanOrEqualTo(products[i - 1].price),
      );
    }
  });
}
