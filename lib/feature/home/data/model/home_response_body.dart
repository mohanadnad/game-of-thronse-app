import 'package:freezed_annotation/freezed_annotation.dart';
part 'home_response_body.g.dart';

@JsonSerializable()
class HomeResponseBody {
  final int id;
  final String firstName;
  final String lastName;
  final String title;
  final String family;
  final String imageUrl;

  HomeResponseBody({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.title,
    required this.family,
    required this.imageUrl,
  });

  factory HomeResponseBody.fromJson(Map<String, dynamic> json) => _$HomeResponseBodyFromJson(json);
  Map<String, dynamic> toJson() => _$HomeResponseBodyToJson(this);
}
