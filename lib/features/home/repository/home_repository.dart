import 'package:base_project_with_bloc/network/data%20manager/data_manger.dart';
import 'package:base_project_with_bloc/network/response/data_model.dart';

class HomeRepository {
  final DataManger dataManager;

  HomeRepository(this.dataManager);

  Future<DataModel> getHomeData() async {
    final bannersRes = await dataManager.getBanners();
    final categoriesRes = await dataManager.getCategory();

    final productsRes = await dataManager.getProducts();

    return DataModel(
      banners: bannersRes.response.data?.banners ?? [],
      categories: categoriesRes.response.data?.categories ?? [],

      products: productsRes.response.data?.products ?? [],
    );
  }
}
