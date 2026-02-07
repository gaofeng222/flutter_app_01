void main(List<String> args) {
  String text = 'hello world';
  print(text);

  const age = 100;
  const userInfo = {'name': '张三', 'age': 50};

  const info = 'my age is $age';
  print(info);

  final news = 'my name is ${userInfo['name']}';
  print(news);
}
