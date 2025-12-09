import 'package:base_project_with_bloc/network/response/banner_response/banner.dart';
import 'package:base_project_with_bloc/network/response/category_response/category.dart';
import 'package:base_project_with_bloc/network/response/product_response/product.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'data_model.freezed.dart';
part 'data_model.g.dart';

@freezed
class DataModel with _$DataModel {
  const factory DataModel({
    List<Banner>? banners,
    List<Category>? categories,
    List<Product>? products,
  }) = _DataModel;

  factory DataModel.fromJson(Map<String, dynamic> json) =>
      _$DataModelFromJson(json);
}
