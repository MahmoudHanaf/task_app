import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_app/core/api/end_points.dart';
import 'package:task_app/core/network/cache_helper.dart';
import 'package:task_app/data/models/home_model.dart';
import 'package:task_app/data/models/menu_model.dart';
import 'package:task_app/presentation/cubit/home/home_screen_state.dart';

class HomeScreenCubit extends Cubit<HomeScreenStates> {
  HomeScreenCubit() : super(HomeInitialState());

  static HomeScreenCubit of(context) =>
      BlocProvider.of<HomeScreenCubit>(context);
  String? userId;
  // late HomeScreenModel homeScreenData;

  HomeModel? homeModel;

  // Method to get authentication headers
  Map<String, String> _getAuthHeaders() {
    // Try to get token from cache first, fallback to hardcoded token
    String? cachedToken = CacheHelper.getData(key: 'auth_token');
    String token =
        cachedToken ??
        'dc079f920655b1fa318449f94781bd364d15cbf598107842319260cc53c29e96';

    return {
      "Content-Type": "application/json",
      "lang": "ar",
      "Authorization": "Bearer $token",
      "token": token,
    };
  }

  // Method to save a new token
  Future<void> saveAuthToken(String token) async {
    await CacheHelper.saveData(key: 'auth_token', value: token);
  }

  // Method to clear the token (useful for logout or when token expires)
  Future<void> clearAuthToken() async {
    await CacheHelper.removeData(key: 'auth_token');
  }

  selectHomeData() async {
    emit(LoadingHomeScreen());
    final dioHelper = Dio();
    try {
      final response = await dioHelper.post(
        EndPoints.selectHomeScreenData,
        data: {
          "filter_type": "2",
          "sort_by_distance": true,
          "latitude": 29.9681281,
          "longitude": 31.1001428,
        },
        options: Options(headers: _getAuthHeaders()),
      );
      print("response : ${response.data}");
      if (response.statusCode == 200) {
        homeModel = HomeModel.fromJson(response.data);

        emit(SuccessHomeScreenItems());
      } else {
        print("error : ${response.data}");
        emit(ErrorHomeScreenItems(message: response.data));
      }
    } on DioException catch (dioError) {
      print("DioException =========> $dioError");
      String errorMessage = "Something went wrong";

      if (dioError.response?.statusCode == 401) {
        errorMessage =
            "Authentication failed. Please check your credentials or login again.";
        // Optionally clear the cached token
        CacheHelper.removeData(key: 'auth_token');
      } else if (dioError.response?.statusCode == 403) {
        errorMessage =
            "Access forbidden. You don't have permission to access this resource.";
      } else if (dioError.response?.statusCode == 404) {
        errorMessage = "Resource not found.";
      } else if (dioError.response?.statusCode == 500) {
        errorMessage = "Server error. Please try again later.";
      } else {
        errorMessage = dioError.message ?? "Network error occurred";
      }

      emit(ErrorHomeScreenItems(message: errorMessage));
    } catch (e) {
      print("error 2 : $e");
      emit(ErrorHomeScreenItems(message: "An unexpected error occurred: $e"));
    }
  }

  MenuModel? menuModel;

  // Alternative method using query parameters if POST body doesn't work
  selectMenuDataWithQuery({
    required int vendorId,
    required int branchId,
  }) async {
    emit(LoadingMenuScreen());
    final dioHelper = Dio();

    try {
      print("Using query parameters approach");
      print("vendorId ==========> $vendorId");
      print("branchId ==========> $branchId");

      final response = await dioHelper.post(
        "${EndPoints.selectMenuData}?vendor_id=$vendorId&branch_id=$branchId",
        options: Options(headers: _getAuthHeaders()),
      );

      print("statusCode: ${response.statusCode}");
      print("response: ${response.data}");

      if (response.statusCode == 200 &&
          response.data["success"] == true &&
          response.data["status_code"] == 200) {
        menuModel = MenuModel.fromJson(response.data);
        emit(SuccessMenuScreenItems());
      } else {
        print("API error: ${response.data}");
        emit(
          ErrorMenuScreenItems(
            message: response.data["message"] ?? "Something went wrong",
          ),
        );
      }
    } on DioException catch (dioError) {
      print("DioException =========> $dioError");
      String errorMessage = "Something went wrong";

      if (dioError.response?.statusCode == 401) {
        errorMessage =
            "Authentication failed. Please check your credentials or login again.";
        CacheHelper.removeData(key: 'auth_token');
      } else if (dioError.response?.statusCode == 403) {
        errorMessage =
            "Access forbidden. You don't have permission to access this resource.";
      } else if (dioError.response?.statusCode == 404) {
        errorMessage = "Resource not found.";
      } else if (dioError.response?.statusCode == 500) {
        errorMessage = "Server error. Please try again later.";
      } else {
        errorMessage = dioError.message ?? "Network error occurred";
      }

      emit(ErrorMenuScreenItems(message: errorMessage));
    } catch (e) {
      print("Exception =========> $e");
      emit(
        ErrorMenuScreenItems(
          message: "An unexpected error occurred: ${e.toString()}",
        ),
      );
    }
  }

  selectMenuData({required int vendorId, required int branchId}) async {
    emit(LoadingMenuScreen());
    final dioHelper = Dio();

    try {
      print("vendorId ==========> $vendorId");
      print("branchId ==========> $branchId");

      // Try FormData format which is commonly expected by PHP APIs
      final formData = FormData.fromMap({
        "vendor_id": vendorId.toString(),
        "branch_id": branchId.toString(),
      });
      print(
        "Request data (FormData): vendor_id=${vendorId.toString()}, branch_id=${branchId.toString()}",
      );

      // Get headers without Content-Type for FormData (Dio will set it automatically)
      final headers = _getAuthHeaders();
      headers.remove("Content-Type"); // Remove Content-Type for FormData

      final response = await dioHelper.post(
        EndPoints.selectMenuData,
        data: formData,
        options: Options(headers: headers),
      );

      print("statusCode: ${response.statusCode}");
      print("response: ${response.data}");

      // ✅ check both HTTP status and the API's own "status_code" field
      if (response.statusCode == 200 &&
          response.data["success"] == true &&
          response.data["status_code"] == 200) {
        menuModel = MenuModel.fromJson(response.data);
        emit(SuccessMenuScreenItems());
      } else {
        print("API error: ${response.data}");
        emit(
          ErrorMenuScreenItems(
            message: response.data["message"] ?? "Something went wrong",
          ),
        );
      }
    } on DioException catch (dioError) {
      print("DioException =========> $dioError");
      String errorMessage = "Something went wrong";

      if (dioError.response?.statusCode == 401) {
        errorMessage =
            "Authentication failed. Please check your credentials or login again.";
        // Optionally clear the cached token
        CacheHelper.removeData(key: 'auth_token');
      } else if (dioError.response?.statusCode == 403) {
        errorMessage =
            "Access forbidden. You don't have permission to access this resource.";
      } else if (dioError.response?.statusCode == 404) {
        errorMessage = "Resource not found.";
      } else if (dioError.response?.statusCode == 500) {
        errorMessage = "Server error. Please try again later.";
      } else {
        errorMessage = dioError.message ?? "Network error occurred";
      }

      emit(ErrorMenuScreenItems(message: errorMessage));
    } catch (e) {
      print("Exception =========> $e");
      emit(
        ErrorMenuScreenItems(
          message: "An unexpected error occurred: ${e.toString()}",
        ),
      );
    }
  }
}
