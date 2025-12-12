import "dart:math";

import "package:flutter_app_01/dart/daY02/demo02.dart";

void main() {
  print('Hello World');
  int sum = fibonacci(10);
  print(sum);

  // 测试Spacecraft
  // var voyager = SpaceCraft('Voyager I', DateTime(2020, 11, 9));
  // print(voyager);
  // voyager.describe();
  // print(voyager.launchDate);
}

int fibonacci(int n) {
  if (n == 1 || n == 0) return n;
  return fibonacci(n - 1) + fibonacci(n - 2);
}
