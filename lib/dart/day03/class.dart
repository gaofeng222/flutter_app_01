void main(List<String> args) {
  print("Hello, World!");

  Person person = Person("Alice", 30);
  person.showInfo();
  print("Person's name: ${person.name}");
  print("Person's age: ${person.age}");
  print("Person's sex: ${person._sex}");

  person._getSex();

  Person person2 = Person.createPerson("刘德华", 40);
  person2.showInfo();
}

// class Person {
//   String? name = "";
//   int? age = 0;

//   Person(name, age) {
//     this.name = name;
//     this.age = age;
//   }

//   void showInfo() {
//     print("Name: $name, Age: $age");
//   }
// }

class Person {
  String? name = "";
  int? age = 0;

  String? _sex = "男";

  Person(this.name, this.age);

  Person.createPerson(this.name, this.age);

  void showInfo() {
    print("Name: $name, Age: $age");
  }

  void _getSex() {
    print(" Sex: $_sex");
  }
}
