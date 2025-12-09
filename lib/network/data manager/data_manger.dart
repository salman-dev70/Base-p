import 'package:base_project_with_bloc/network/data%20manager/data_manger_imp.dart';
import 'package:base_project_with_bloc/network/response/main_response.dart';
import 'package:base_project_with_bloc/network/response/response_model.dart';
import 'package:base_project_with_bloc/network/service/local_api_client.dart';
import 'package:dio/dio.dart';

class DataManger extends DataMangerImp {
  late LocalApiClient _localApiClient;

  DataManger(this._localApiClient);

  @override
  Future<MainResponse> getBanners() {
    return _localApiClient
        .mockApiCall('banner')
        .then((successResponse) => successResponse)
        .catchError((e) => _returnRunTimeTypeError(e));
  }

  @override
  Future<MainResponse> getCategory() {
    return _localApiClient
        .mockApiCall('category')
        .then((successResponse) => successResponse)
        .catchError((e) => _returnRunTimeTypeError(e));
  }

  @override
  Future<MainResponse> getProducts() {
    return _localApiClient
        .mockApiCall('products')
        .then((successResponse) => successResponse)
        .catchError((e) => _returnRunTimeTypeError(e));
  }

  @override
  Future<MainResponse> getdeals() {
    return _localApiClient
        .mockApiCall('deals')
        .then((successResponse) => successResponse)
        .catchError((e) => _returnRunTimeTypeError(e));
  }

  MainResponse _returnRunTimeTypeError(e) {
    switch (e.runtimeType) {
      case DioException:
        return _errorHandling(e);
      default:
        return MainResponse(
          response: ResponseModel(status: false, message: e.toString()),
        );
    }
  }

  MainResponse _errorHandling(DioException e) {
    final errorResponse = e.response;
    if (errorResponse?.data != null) {
      var jsonResponse = MainResponse.fromJson(errorResponse?.data);
      return MainResponse(
        response: ResponseModel(
          message: jsonResponse.response.message,
          status: jsonResponse.response.status,
          errorCode: errorResponse?.statusCode,
        ),
      );
    } else {
      return MainResponse(
        response: ResponseModel(
          message: '',
          status: false,
          errorCode: errorResponse?.statusCode,
        ),
      );
    }
  }
}
