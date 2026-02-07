import "./abstract.dart";

class Dog extends Animal {
  String breed;

  Dog(String name, int age, this.breed) : super(name, age);

  @override
  void eat() {
    print("$name is eating.");
  }

  @override
  void sleep() {
    print("$name is sleeping.");
  }

  void bark() {
    print("$breed is barking.");
  }
}

void main(List<String> args) {
  Dog dog = Dog("Buddy", 3, "Golden Retriever");
  dog.eat();
  dog.sleep();
  dog.bark();
}
