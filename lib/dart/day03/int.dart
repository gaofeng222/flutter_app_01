void main(List<String> args) {
  num number = 100;
  print(number);

  int number2 = 200;
  print(number2);

  double number3 = 3.1415926;
  print(number3);

  number2 = number3.toInt();
  print(number2);

  number = number.roundToDouble();
  print(number);
}
