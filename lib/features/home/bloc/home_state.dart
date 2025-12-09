import 'package:base_project_with_bloc/network/response/banner_response/banner.dart';
import 'package:base_project_with_bloc/network/response/category_response/category.dart';
import 'package:base_project_with_bloc/network/response/deals_response/deal.dart';
import 'package:base_project_with_bloc/network/response/product_response/product.dart';

class HomeState {
  final bool isLoading;
  final List<Banner> banners;
  final List<Category> categories;
  final List<Deal> deals;
  final List<Product> products;
  final String? error;

  const HomeState({
    this.isLoading = false,
    this.banners = const [],
    this.categories = const [],
    this.deals = const [],
    this.products = const [],
    this.error,
  });

  HomeState copyWith({
    bool? isLoading,
    List<Banner>? banners,
    List<Category>? categories,
    List<Deal>? deals,
    List<Product>? products,
    String? error,
  }) {
    return HomeState(
      isLoading: isLoading ?? this.isLoading,
      banners: banners ?? this.banners,
      categories: categories ?? this.categories,
      deals: deals ?? this.deals,
      products: products ?? this.products,
      error: error ?? this.error,
    );
  }
}
