import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:game_of_thronse/feature/home/data/model/home_response_body.dart';

class CharacterDesing extends StatelessWidget {
  const CharacterDesing({super.key, required this.charcter});
  final HomeResponseBody charcter;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      width: 168.w,
      height: 232.h,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20.r), color: Colors.black),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.only(topLeft: Radius.circular(20.r), topRight: Radius.circular(20.r)),
            child: Image.network(charcter.imageUrl, fit: BoxFit.cover, height: 140.h, width: double.infinity),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.0.w, vertical: 12.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${charcter.firstName} ${charcter.lastName}',
                  style: TextStyle(color: Colors.deepPurple, fontSize: 16, fontWeight: FontWeight.w700),
                ),
                Text(charcter.title, style: TextStyle(fontSize: 13, color: Colors.deepPurple)),
                Text(
                  charcter.family,
                  style: TextStyle(color: Colors.blueGrey, fontSize: 13, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
