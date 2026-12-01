import 'package:flutter/material.dart';
import 'package:game_of_thronse/core/di/getit.dart';
import 'package:game_of_thronse/core/routes/app_router.dart';
import 'package:game_of_thronse/game_of_thrones.dart';

void main() {
  setupGitIt();
  runApp(GameOfThrones(appRouter: AppRouter()));
}
