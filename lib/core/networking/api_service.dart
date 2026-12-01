import 'package:dio/dio.dart';
import 'package:game_of_thronse/core/networking/api_constant.dart';
import 'package:game_of_thronse/feature/home/data/model/home_response_body.dart';
import 'package:retrofit/error_logger.dart';
import 'package:retrofit/http.dart';
part 'api_service.g.dart';

@RestApi(baseUrl: ApiConstant.baseUrl)
abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl}) = _ApiService;
  @GET(ApiConstant.characters)
  Future<List<HomeResponseBody>> getCharacters();
}
