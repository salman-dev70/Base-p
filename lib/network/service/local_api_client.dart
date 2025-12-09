import 'dart:convert';

import 'package:base_project_with_bloc/network/response/main_response.dart';
import 'package:flutter/services.dart';

class LocalApiClient {
  static const _jsonDir = 'assets/json/';
  static const _jsonExtension = '.json';

  Future<MainResponse> mockApiCall(String file) async {
    final resourcePath = _jsonDir + file + _jsonExtension;

    String data = await rootBundle.loadString(resourcePath);
    final jsonResult = json.decode(data);
    return MainResponse.fromJson(jsonResult);
  }
}
