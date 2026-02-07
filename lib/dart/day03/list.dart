void main(List<String> args) {
  List<int> numbers = [1, 2, 3, 4, 5];
  print(numbers);

  // 访问列表元素
  print(numbers[0]); // 输出: 1
  print(numbers[1]); // 输出: 2

  // 遍历列表
  for (var number in numbers) {
    print(number);
  }
  // 修改列表元素
  numbers[0] = 100;
  print(numbers);

  // 添加元素
  numbers.add(6);
  print(numbers);

  // 添加多个
  numbers.addAll([7, 8, 9]);
  print(numbers);

  // 根据索引删除
  numbers.removeAt(0);
  print(numbers);

  // 判断是否为空
  print(numbers.isEmpty); // 输出: false

  bool contains3 = numbers.contains(3);
  print(contains3); // 输出: true

  // numbers.forEach(print);

  bool anyGreaterThan5 = numbers.any((number) => number > 5);
  print(anyGreaterThan5); // 输出: true
  // 过滤列表元素
  List<int> filteredNumbers = numbers.where((number) => number > 5).toList();
  print(filteredNumbers); // 输出: [6, 7, 8, 9]
}
