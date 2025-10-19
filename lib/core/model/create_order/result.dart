import '../search_product/product.dart';
import 'Response.dart';

class Result {
  int? _status;
  List<Product>? _productsNotHaveQuantity;
  List<Product>? _productsNotHaveInBranch;
  Response? _response;
  String? _message;

  Result({
    int? status,
    Response? response,
    String? message,
    List<Product>? productsNotHaveQuantity,
    List<Product>? productsNotHaveInBranch,
  }) {
    _status = status;
    _response = response;
    _message = message;
    _productsNotHaveQuantity = productsNotHaveQuantity;
    _productsNotHaveInBranch = productsNotHaveInBranch;
  }

  int? get status => _status;

  Response? get response => _response;

  String? get message => _message;

  List<Product> get productsNotHaveQuantity => _productsNotHaveQuantity ?? [];

  List<Product> get productsNotHaveInBranch => _productsNotHaveInBranch ?? [];

  Result.fromJson(dynamic json) {
    _status = json['status'];
    _response =
        json['response'] != null ? Response.fromJson(json['response']) : null;
    _message = json['message'];
    _productsNotHaveQuantity =
        json['products_not_have_quantity'] != null
            ? List<Product>.from(
              json['products_not_have_quantity'].map(
                (x) => Product.fromJson(x),
              ),
            )
            : null;
    _productsNotHaveInBranch =
        json['products_not_have_in_branch'] != null
            ? List<Product>.from(
              json['products_not_have_in_branch'].map(
                (x) => Product.fromJson(x),
              ),
            )
            : null;
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = _status;
    if (_response != null) {
      map['response'] = _response?.toJson();
    }
    map['message'] = _message;
    return map;
  }
}
