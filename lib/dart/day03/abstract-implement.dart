import "./abstract.dart";

class Bird implements Animal {
  String name;
  int age;

  Bird(this.name, this.age);

  @override
  void eat() {
    print("$name is eating.");
  }

  @override
  void sleep() {
    print("$name is sleeping.");
  }
}

void main(List<String> args) {
  Bird bird = Bird("Tweety", 1);
  bird.eat();
  bird.sleep();
}
