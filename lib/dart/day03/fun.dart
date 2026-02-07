void main(List<String> args) {
  int a = 10;
  int b = 20;

  int result = add(a, b);
  print(result);

  showName();
}

int add(int a, int b) {
  return a + b;
}

void showName() {
  print("Hello, World!");
}
