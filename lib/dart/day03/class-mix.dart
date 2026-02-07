mixin Flyable {
  void fly(String name) {
    print("I am flying, my name is $name.");
  }
}

class Bird with Flyable {
  String name;

  Bird(this.name);

  void showInfo() {
    print("My name is $name.");
  }
}

void main(List<String> args) {
  Bird bird = Bird("Tweety");
  bird.showInfo();
  bird.fly(bird.name);
}
