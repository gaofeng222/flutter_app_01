void main() {
  List<int> numbers = [1, 2, 3];
  numbers.add(4);
  print(numbers);

  List<String> strings = numbers.map((e) => "Number $e").toList();
  print(strings);
}
