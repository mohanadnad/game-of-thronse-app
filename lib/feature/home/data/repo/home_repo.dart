import 'package:game_of_thronse/core/networking/api_error_handler.dart';
import 'package:game_of_thronse/core/networking/api_result.dart';
import 'package:game_of_thronse/core/networking/api_service.dart';
import 'package:game_of_thronse/feature/home/data/model/home_response_body.dart';

class HomeRepo {
  final ApiService _apiService;

  HomeRepo(this._apiService);
  Future<ApiResult<List<HomeResponseBody>>> getCharacters() async {
    try {
      final response = await _apiService.getCharacters();
      return ApiResult.success(response);
    } catch (error) {
      return ApiResult.failure(ErrorHandler.handle(error));
    }
  }
}
