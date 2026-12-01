import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:game_of_thronse/core/routes/app_router.dart';
import 'package:game_of_thronse/core/routes/routes.dart';

class GameOfThrones extends StatelessWidget {
  const GameOfThrones({super.key, required this.appRouter});
  final AppRouter appRouter;
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MaterialApp(
        theme: ThemeData(primaryColor: Colors.blue, scaffoldBackgroundColor: Colors.white),
        debugShowCheckedModeBanner: false,
        initialRoute: Routes.homePage,
        onGenerateRoute: appRouter.genRouter,
      ),
    );
  }
}
