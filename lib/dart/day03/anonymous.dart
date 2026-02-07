void main(List<String> args) {
  print(test(10, 20));

  showName(() {
    print("Hello, World!");
  });

  int result = add2(100, 230);
  print(result);
}

Function test = (int a, int b) {
  return a + b;
};

void showName(Function fun) {
  fun();
}

int add(int a, int b) {
  return a + b;
}

int add2(int a, int b) => a + b;
