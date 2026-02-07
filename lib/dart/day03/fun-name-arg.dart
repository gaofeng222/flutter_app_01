void main(List<String> args) {
  int a = 10;
  int b = 20;

  int result = add(a, b);
  print(result);

  showName("Alice");

  String result1 = combine("Hello", b: "Bob", c: "!!!");
  print(result1);
}

int add(int a, int b) {
  return a + b;
}

void showName(String name) {
  print("Hello, $name!");
}

String combine(String a, {String? b = "World", String? c = "!"}) {
  return "$a $b $c";
}
