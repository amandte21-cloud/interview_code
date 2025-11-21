import 'dart:nativewrappers/_internal/vm/lib/ffi_allocation_patch.dart';

import 'package:get/get.dart';
import 'package:interview_code/domain/usecase/product_usecase.dart';

class ProductController extends GetxController {
  final ProductUseCase productUseCase;
  ProductController({required this.productUseCase});

  fetchProduct() {
    var productuse = productUseCase.execute();
    // we need to use fold for handling the failure and success response for that after that we need to update into the UI.
  }
}
