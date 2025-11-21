import 'package:dartz/dartz.dart';
import 'package:interview_code/core/expection_helper/failure.dart';
import 'package:interview_code/data/model/response/product_model.dart';

abstract class ProductRemoteDataSource {
  Future<Either<Failure, ProductModel>> fetchProduct();
}
