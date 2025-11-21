import 'dart:async';
import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import 'package:interview_code/core/expection_helper/failure.dart';
import 'package:interview_code/data/datasource/product_remote_data_source.dart';
import 'package:interview_code/data/model/response/product_model.dart';

class ProductRemoteDataSourceImpl extends ProductRemoteDataSource {
  @override
  Future<Either<Failure, ProductModel>> fetchProduct() async {
    try {
      // Simulating API call - replace with actual endpoint
      final response = await http.get(
        Uri.parse('https://fakestoreapi.com/products'),
      );
      if (response.statusCode == 200) {
        var jsonData = json.decode(response.body);
        return Right(ProductModel.fromJson(jsonData));
      }
    } catch (e) {
      throw Exception(",dsjhfsfdfk");
    }
    throw UnimplementedError();
  }
}
