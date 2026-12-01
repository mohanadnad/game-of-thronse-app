import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:game_of_thronse/core/networking/api_result.dart';
import 'package:game_of_thronse/feature/home/data/repo/home_repo.dart';
import 'package:game_of_thronse/feature/home/logic/cubit/home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final HomeRepo _homeRepo;
  HomeCubit(this._homeRepo) : super(HomeState.initial());
  void emitCharacter() async {
    emit(HomeState.loading());
    final response = await _homeRepo.getCharacters();
    response.when(
      success: (homeRespons) {
        emit(HomeState.success(homeRespons));
      },
      failure: (error) {
        emit(HomeState.error(error: error.apiErrorModel.message ?? ''));
      },
    );
  }
}
