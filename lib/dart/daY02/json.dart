import 'dart:convert';

class User {
  final String name;
  final String email;

  User(this.name, this.email);

  // factory constructor
  User.fromJson(Map<String, dynamic> json)
    : name = json['name'],
      email = json['email'];

  Map<String, dynamic> toJson() => {'name': name, 'email': email};
}

void main() {
  String data = '{"name": "John", "age": 30, "email": "596642721@qq.com"}';

  // final user = jsonDecode(data) as Map<String, dynamic>;
  // print(user['name']);
  // print(user['age']);

  final userMap = jsonDecode(data) as Map<String, dynamic>;
  final user = User.fromJson(userMap);
  print(user.name);
  print(user.email);
}
