import 'package:json_annotation/json_annotation.dart';

@JsonSerializable()
class User {
  String name;
  String email;
  User(this.name, this.email);
}
