void main(List<String> args) {
  String? username = 'Alice';

  username = null;

  print(username);

  print(username?.startsWith("b"));

  print(username?.length);

  String name = username ?? '刘德华';
  print(name);
}
