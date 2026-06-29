import 'package:dio/dio.dart';
import '../core/constants/app_constants.dart';
import '../core/network/dio_client.dart';
import '../models/search_response.dart';

class ApiService {
  final DioClient _dioClient;

  ApiService(this._dioClient);

  Future<SearchResponse> getBooks() async {
    try {
      final response = await _dioClient.dio.get(
        AppConstants.searchEndpoint,
        queryParameters: {
          'subject': 'children',
          'limit': 20,
        },
      );
      return SearchResponse.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }
}
