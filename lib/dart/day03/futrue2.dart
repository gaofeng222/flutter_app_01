void main(List<String> args) {
  Future f = Future(() {
    return "Hello Future";
    // throw "Error";
  });

  f
      .then((res) {
        print(res);
      })
      .catchError((err) {
        print("Caught error: $err");
      })
      .whenComplete(() {
        print("Future completed");
      });
}
