import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:green_orchard/models/product_sort.dart';
import 'package:green_orchard/services/catalog_service.dart';

void main() {
  for (final entry in <ProductSort, String>{
    ProductSort.newest: 'created_at.desc,id.asc',
    ProductSort.priceLowToHigh: 'price.asc,id.asc',
    ProductSort.priceHighToLow: 'price.desc,id.asc',
    ProductSort.name: 'name.asc,id.asc',
  }.entries) {
    test('${entry.key.name} sorts on the server and preserves every filter',
        () async {
      late Uri requested;
      final client = SupabaseClient(
        'https://example.supabase.co',
        'test-key',
        httpClient: MockClient((request) async {
          requested = request.url;
          return http.Response('[]', 200,
              request: request, headers: {'content-type': 'application/json'});
        }),
      );
      addTearDown(client.dispose);
      final products = await CatalogService(client: client).getProducts(
        sort: entry.key,
        search: 'apple',
        categoryId: 'fruit',
        minPrice: 5,
        maxPrice: 50,
        availableOnly: true,
      );
      expect(products, isEmpty);
      expect(requested.queryParameters['order']!.replaceAll('.nullslast', ''),
          entry.value);
      expect(requested.queryParameters['name'], 'ilike.%apple%');
      expect(requested.queryParameters['category_id'], 'eq.fruit');
      expect(requested.queryParametersAll['price'], ['gte.5.0', 'lte.50.0']);
      expect(requested.queryParameters['is_available'], 'eq.true');
    });
  }
}
