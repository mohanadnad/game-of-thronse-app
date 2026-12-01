import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:game_of_thronse/core/di/getit.dart';
import 'package:game_of_thronse/core/routes/routes.dart';
import 'package:game_of_thronse/feature/home/logic/cubit/home_cubit.dart';
import 'package:game_of_thronse/feature/home/ui/home_page.dart';

class AppRouter {
  Route genRouter(RouteSettings setting) {
    switch (setting.name) {
      case Routes.homePage:
        return MaterialPageRoute(
          builder: (_) => BlocProvider(create: (context) => gitIt<HomeCubit>()..emitCharacter(), child: HomePage()),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(body: Center(child: Text('No route defined for ${setting.name}'))),
        );
    }
  }
}
