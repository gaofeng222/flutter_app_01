void main(List<String> args) {
  int a = 10;

  switch (a) {
    case 10:
      print('a 等于 10');
      break;
    case 20:
      print('a 等于 20');
      break;
    default:
      print('a 不等于 10 也不等于 20');
  }

  String name = 'Alice';

  switch (name) {
    case 'Alice':
    case 'alice':
      print('Hello, Alice!');
      break;
    case 'Bob':
      print('Hello, Bob!');
      break;
    default:
      print('Hello, stranger!');
  }
}
