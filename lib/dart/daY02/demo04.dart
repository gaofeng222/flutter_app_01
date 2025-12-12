void main() {
  // var record = (name: 'Bob', age: 42, phone: '555-123-4567', "first name");
  // print(record.$1);

  // (int, int) swap((int, int) data) {
  //   var (a, b) = data;
  //   return (b, a);
  // }

  // (int, int) result = swap((3, 2));
  // print(result);

  //

  (String name, int age) userInfo(Map<String, dynamic> user) {
    return (user['name'], user['age']);
  }

  final json = <String, dynamic>{'name': 'Bob', 'age': 42};
  // (String name, int age) result2 = userInfo(json);

  // var name = result2.$1;
  // var age = result2.$2;

  // var (name, age) = userInfo(json);

  // print('$name is $age years old.');

  ({String name, int age}) userInfo2(Map<String, dynamic> user) {
    return (name: user['name'], age: user['age']);
  }

  final (:name, :age) = userInfo2(json);
  print('$name is $age years old.');

  var wf = WannabeFunction();
  var out = wf('Hi', 'there,', 'gang');

  print(out);
}

class WannabeFunction {
  String call(String a, String b, String c) => '$a $b $c!';
}
