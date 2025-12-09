import 'package:base_project_with_bloc/network/response/main_response.dart';

abstract class DataMangerImp {
  Future<MainResponse> getBanners();
  Future<MainResponse> getCategory();
  Future<MainResponse> getProducts();
  Future<MainResponse> getdeals();
}
