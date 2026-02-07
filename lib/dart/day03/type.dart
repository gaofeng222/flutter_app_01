void main(List<String> args) {
  List<String> names = ['Alice', 'Bob', 'Charlie'];
  print(names);

  var value = getValue("Hello");
  print(value);

  var value2 = getValue(123);
  print(value2);

  Student<String> student1 = Student("Alice");
  print(student1.name);

  Student<int> student2 = Student(123);
  print(student2.name);
}

T getValue<T>(T value) {
  print(value);
  return value;
}

class Student<T> {
  T? name;

  Student(this.name);
}
