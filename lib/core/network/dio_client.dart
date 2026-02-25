import 'package:dio/dio.dart';
import '../constants/api_constants.dart';
import '../storage/local_storage.dart';

class DioClient {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {
        "Content-Type": "application/json",
      },
    ),
  );

  static Dio get instance {
    _dio.interceptors.clear();

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await LocalStorage.getAccessToken();
          if (token != null) {
            options.headers["Authorization"] = "Bearer $token";
          }
          return handler.next(options);
        },
        onError: (error, handler) async {
          if (error.response?.statusCode == 401) {
            final refreshToken = await LocalStorage.getRefreshToken();

            if (refreshToken != null) {
              try {
                final response = await _dio.post(
                  ApiConstants.refreshToken,
                  data: {"refreshToken": refreshToken},
                );

                final newAccess = response.data["data"]["accessToken"];
                final newRefresh = response.data["data"]["refreshToken"];

                await LocalStorage.saveTokens(newAccess, newRefresh);

                error.requestOptions.headers["Authorization"] =
                "Bearer $newAccess";

                final retryResponse =
                await _dio.fetch(error.requestOptions);

                return handler.resolve(retryResponse);
              } catch (e) {
                await LocalStorage.clearTokens();
              }
            }
          }
          return handler.next(error);
        },
      ),
    );

    return _dio;
  }
}