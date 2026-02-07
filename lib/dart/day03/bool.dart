void main(List<String> args) {
  bool isTrue = true;
  print(isTrue);

  isTrue = false;
  print(isTrue);

  var msg = isTrue ? '条件为真' : '条件为假';
  print(msg);
}
