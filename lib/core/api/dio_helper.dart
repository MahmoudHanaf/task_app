import 'package:dio/dio.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

class DioHelper {
  final Dio _dio;

  DioHelper({Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              connectTimeout: const Duration(milliseconds: 6000),
              receiveTimeout: const Duration(milliseconds: 6000),
            ),
          );

  /// Check if there is an active internet connection
  Future<bool> _isConnected() async {
    final connectivityResult = await Connectivity().checkConnectivity();
    return connectivityResult != ConnectivityResult.none;
  }

  /// Generic method to make HTTP requests with error and connection handling
  Future<T> request<T>({
    required String url,
    required String method, // e.g., GET, POST
    Map<String, dynamic>? queryParameters,
    Map<String, dynamic>? data,
    Options? options,
  }) async {
    if (!await _isConnected()) {
      throw Exception("No internet connection. Please check your network.");
    }

    try {
      Response response = await _dio.request(
        url,
        queryParameters: queryParameters,
        data: data,
        options: options ?? Options(method: method),
      );
      return response.data;
    } on DioException catch (dioError) {
      throw _handleDioError(dioError);
    } catch (error) {
      throw Exception("An unexpected error occurred: $error");
    }
  }

  /// Handles Dio-specific errors and categorizes them
  String _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.cancel:
        return "تم إلغاء الطلب.";
      case DioExceptionType.connectionTimeout:
        return "انتهت مهلة الاتصال. الرجاء المحاولة لاحقًا.";
      case DioExceptionType.receiveTimeout:
        return "انتهت مهلة الاستلام. الرجاء المحاولة لاحقًا.";
      case DioExceptionType.sendTimeout:
        return "انتهت مهلة الإرسال. الرجاء المحاولة لاحقًا.";
      case DioExceptionType.badResponse:
        // معالجة أخطاء استجابة HTTP
        return "حدث خطأ فى الخادم برجاء المحاولة مرة أخرى";
      case DioExceptionType.connectionError:
        if (error.message!.contains("SocketException")) {
          return "لا يوجد اتصال بالإنترنت. يرجى التحقق من الشبكة";
        }
        return "لا يوجد اتصال بالإنترنت. يرجى التحقق من الشبكة";
      default:
        return "حدث خطأ ما برجاء المحاولة مرة أخرى";
    }
  }
}
