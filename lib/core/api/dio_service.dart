import 'package:dio/dio.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DioService {
  // final Dio _dio = Dio();

  static Dio? _dio;
  static final Map<String, Dio> _dioInstances = {};

  static void init() {
    _dio = Dio(BaseOptions(
      receiveDataWhenStatusError: true,
    ));

    _dio!.interceptors.add(PrettyDioLogger());
  }

  static Dio getDioInstance(String baseUrl) {
    if (!_dioInstances.containsKey(baseUrl)) {
      _dioInstances[baseUrl] = Dio(BaseOptions(
        baseUrl: baseUrl,
        receiveDataWhenStatusError: true,
      ));

      _dioInstances[baseUrl]!.interceptors.add(PrettyDioLogger());
    }

    return _dioInstances[baseUrl]!;
  }

  static Future<Response> getData({
    String? url,
    Map<String, dynamic>? query,
    String? baseUrl,
    String? token,
    dynamic data,
  }) async {
    final dioInstance = getDioInstance(baseUrl ?? "");
    dioInstance.options.headers = {
      'lang': 'en',
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
    return await dioInstance.get(url ?? "", queryParameters: query, data: data);
  }

  static Future<Response> postData({
    required String url,
    Map<String, dynamic>? query,
    dynamic data,
    String? baseUrl,
    String? token,
    String? contentType,
  }) async {
    final dioInstance = getDioInstance(baseUrl ?? "");
    dioInstance.options.headers = {
      'lang': 'en',
      'Content-Type': contentType ?? 'application/json',
      'Authorization': 'Bearer $token',
    };
    return await dioInstance.post(url, queryParameters: query, data: data);
  }

  static Future<Response> putData({
    required String url,
    Map<String, dynamic>? query,
    Map<String, dynamic>? data,
    String? baseUrl,
    String? token,
  }) async {
    final dioInstance = getDioInstance(baseUrl ?? "");
    dioInstance.options.headers = {
      'lang': 'ar',
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
    return await dioInstance.put(url, queryParameters: query, data: data);
  }

  static Future<Response> deleteData({
    required String url,
    Map<String, dynamic>? query,
    Map<String, dynamic>? data,
    String? baseUrl,
    String? token,
  }) async {
    final dioInstance = getDioInstance(baseUrl ?? "");
    dioInstance.options.headers = {
      'lang': 'en',
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
    return await dioInstance.delete(url, queryParameters: query, data: data);
  }

  static Future<Response> patchData({
    required String url,
    Map<String, dynamic>? query,
    Map<String, dynamic>? data,
    String? baseUrl,
    String? token,
  }) async {
    final dioInstance = getDioInstance(baseUrl ?? "");
    dioInstance.options.headers = {
      'lang': 'en',
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
    return await dioInstance.patch(url, queryParameters: query, data: data);
  }
  // Future<void> fetchData(
  //   String endPoint,
  // ) async {
  //   // Check network connectivity
  //   var connectivityResult = await Connectivity().checkConnectivity();
  //   if (connectivityResult == ConnectivityResult.none) {
  //     print('No internet connection. Please try again later.');
  //     return;
  //   }

  //   try {
  //     final response = await _dio.get(endPoint); // Adjust the endpoint as needed
  //     print('Response data: ${response.data}');
  //   } on DioError catch (e) {
  //     // Handle Dio specific errors
  //     _handleDioError(e);
  //   } catch (e) {
  //     // Handle any other exceptions
  //     print('An unexpected error occurred: $e');
  //   }
  // }

  static var connectivityResult = Connectivity().checkConnectivity();

  static String handleDioError(DioException e) {
    if (connectivityResult == ConnectivityResult.none) {
      print('No internet connection. Please try again later.');
    }
    if (e.type == DioExceptionType.cancel) {
      return "Request was cancelled: ${e.message}";
    } else if (e.type == DioExceptionType.connectionTimeout) {
      return "Connection timeout: ${e.message}";
    } else if (e.type == DioExceptionType.sendTimeout) {
      return "Send timeout: ${e.message}";
    } else if (e.type == DioExceptionType.receiveTimeout) {
      print('Receive timeout: ${e.message}');
      return "Receive timeout: ${e.message}";
    } else if (e.type == DioExceptionType.receiveTimeout) {
      // The server responded with a non-2xx status code
      return "Response data: ${e.response?.data}";
    } else {
      // Other errors

      return "Unexpected error: ${e.message}";
    }
  }
}
