import 'package:flutter/material.dart';
import 'package:game_of_thronse/feature/home/ui/widget/character_bloc_builder.dart';

class HomePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: SafeArea(child: Column(children: [CharacterBlocBuilder()])),
      ),
    );
  }
}
