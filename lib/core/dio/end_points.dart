// core/dio/end_points.dart
enum Endpoint {
  login,
  getProducts,
  fetchCategories,
  fetchCategoryStores,
}

extension EndpointExtension on Endpoint {
  String get value {
    switch (this) {
      case Endpoint.getProducts:
        return 'type-shops';
      case Endpoint.fetchCategories:
        return 'products';
      case Endpoint.fetchCategoryStores:
        return 'nearest-shops';
      case Endpoint.login:
        // TODO: Handle this case.
        throw UnimplementedError();
    }
  }
}
