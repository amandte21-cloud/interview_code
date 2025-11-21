import 'package:interview_code/data/model/response/product_model.dart';

extension FancyNum on num {}

extension ProductModelEntity on ProductModel {
  toEntity() {
    return ProductModel(id: this.id, image: this.image);
  }
}
