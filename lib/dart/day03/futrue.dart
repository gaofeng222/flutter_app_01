void main(List<String> args) {
  Future.delayed(Duration(seconds: 2), () {
    print("Hello after 2 seconds");
  });

  Future.delayed(Duration(seconds: 3)).then((_) {
    print("Hello after 3 seconds");
  });
}
