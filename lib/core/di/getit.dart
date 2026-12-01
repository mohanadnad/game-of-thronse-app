import 'package:game_of_thronse/core/networking/api_service.dart';
import 'package:game_of_thronse/core/networking/dio_factory.dart';
import 'package:game_of_thronse/feature/home/data/repo/home_repo.dart';
import 'package:game_of_thronse/feature/home/logic/cubit/home_cubit.dart';
import 'package:get_it/get_it.dart';

final gitIt = GetIt.instance;
final dio = DioFactory.gitDio();

Future<void> setupGitIt() async {
  gitIt.registerLazySingleton<ApiService>(() => ApiService(dio));
  gitIt.registerFactory<HomeCubit>(() => HomeCubit(gitIt()));
  gitIt.registerLazySingleton<HomeRepo>(() => HomeRepo(gitIt()));
}
