import 'package:dartz/dartz.dart';
import 'package:interview_code/core/expection_helper/failure.dart';
import 'package:interview_code/data/model/response/product_model.dart';
import 'package:interview_code/domain/repository/product_repository.dart';

class ProductUseCase implements BaseUseCase {
  final ProductRepository productRepository;

  ProductUseCase(this.productRepository);

  @override
  Future<Either<Failure, ProductModel>> execute() {
    try {
      return productRepository.fetchProduct();
    } catch (e) {
      throw Exception("some this went wrong");
    }
  }
}

abstract class BaseUseCase<T, P> {
  Future<Either<Failure, T>> execute();
}
