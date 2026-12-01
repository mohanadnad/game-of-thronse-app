import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:game_of_thronse/feature/home/logic/cubit/home_cubit.dart';
import 'package:game_of_thronse/feature/home/logic/cubit/home_state.dart';
import 'package:game_of_thronse/feature/home/ui/widget/character_desing.dart';

class CharacterBlocBuilder extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        return state.when(
          initial: () => const SizedBox.shrink(),
          loading: () => loding(),
          error: (error) => Center(child: Text(error)),
          success: (data) {
            return GridView.builder(
              padding: EdgeInsets.zero,
              clipBehavior: .none,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: data.length,
              gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 240.w,
                crossAxisSpacing: 0.w,
                mainAxisSpacing: 4.h,
                childAspectRatio: 0.72,
              ),
              itemBuilder: (context, index) {
                final character = data[index];
                return CharacterDesing(charcter: character)
                    .animate(delay: (index < 8 ? index * 80 : 0).ms)
                    .fadeIn()
                    .slideY(begin: 0.2);
              },
            );
          },
        );
      },
    );
  }

  Widget loding() {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 300),
        child: CircularProgressIndicator(color: Colors.blue),
      ),
    );
  }
}
