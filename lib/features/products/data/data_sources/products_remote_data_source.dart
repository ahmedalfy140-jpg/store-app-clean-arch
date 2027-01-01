

import 'package:dio/dio.dart';
import 'package:store_app_clean_arch/features/products/data/models/product_models.dart';

class ProductsRemoteDataSource {
  final Dio dio;

  ProductsRemoteDataSource(this.dio);

  Future<List<ProductModels>> getproduct() async {
    final response = await dio.get(
      'https://dummyjson.com/products',
      queryParameters: const {'limit': 20},
    );

    final payload = response.data as Map<String, dynamic>;
    final products = payload['products'] as List<dynamic>;

    return products
        .map((product) => ProductModels.fromjson(product as Map<String, dynamic>))
        .toList();
  }
}
