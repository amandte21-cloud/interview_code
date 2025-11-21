import 'package:dartz/dartz.dart';
import 'package:interview_code/core/expection_helper/failure.dart';
import 'package:interview_code/data/datasource/product_remote_data_source.dart'
    show ProductRemoteDataSource;
import 'package:interview_code/data/model/response/product_model.dart';

abstract class ProductRepository {
  Future<Either<Failure, ProductModel>> fetchProduct();
}

class ProductRepositoryImpl extends ProductRepository {
  ProductRepositoryImpl({required this.productRemoteDataSource});
  final ProductRemoteDataSource productRemoteDataSource;

  @override
  Future<Either<Failure, ProductModel>> fetchProduct() {
    try {
      return productRemoteDataSource.fetchProduct();
    } catch (e) {
      throw Exception("some thing went wrong");
    }
  }
}
