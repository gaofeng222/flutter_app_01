import './class.dart';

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
