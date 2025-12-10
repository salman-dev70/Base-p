import 'package:base_project_with_bloc/network/data%20manager/data_manger.dart';
import 'package:base_project_with_bloc/network/response/banner_response/banner.dart';
import 'package:base_project_with_bloc/network/response/category_response/category.dart';
import 'package:base_project_with_bloc/network/response/product_response/product.dart';

class HomeRepository {
  final DataManger dataManager;

  HomeRepository(this.dataManager);

  Future<List<Banner>> getBanners() async {
    final res = await dataManager.getBanners();
    return res.response.data?.banners ?? [];
  }

  Future<List<Category>> getCategories() async {
    final res = await dataManager.getCategory();
    return res.response.data?.categories ?? [];
  }

  Future<List<Product>> getProducts() async {
    final res = await dataManager.getProducts();
    return res.response.data?.products ?? [];
  }
}
