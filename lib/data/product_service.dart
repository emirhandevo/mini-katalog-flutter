import 'dart:convert';
import 'dart:io';
import '../models/product.dart';

class ProductService {
  final String url;
  const ProductService(this.url);

  Future<List<Product>> fetchProducts() async {
    final client = HttpClient();
    final request = await client.getUrl(Uri.parse(url));
    final response = await request.close();

    if (response.statusCode != 200) {
      client.close();
      throw Exception('HTTP ${response.statusCode}');
    }

    final body = await response.transform(utf8.decoder).join();
    final decoded = jsonDecode(body) as Map<String, dynamic>;

    final products = (decoded['products'] as List<dynamic>)
        .map((e) => Product.fromJson(e as Map<String, dynamic>))
        .toList();

    client.close();
    return products;
  }
}