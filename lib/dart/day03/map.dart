void main(List<String> args) {
  Map<String, int> map = {'a': 1, 'b': 2, 'c': 3};
  print(map);

  // 列出map类型所有的demo演示
  // 访问map元素
  print(map['a']); // 输出: 1
  print(map['b']); // 输出: 2
  print(map['c']); // 输出: 3

  // 遍历map元素
  map.forEach((key, value) {
    print('$key: $value');
  });

  // 添加元素
  map['d'] = 4;
  print(map);

  // 删除元素
  map.remove('a');
  print(map);

  // 判断是否包含某个key
  print(map.containsKey('b')); // 输出: true

  // 判断是否包含某个value
  print(map.containsValue(2)); // 输出: true
}
