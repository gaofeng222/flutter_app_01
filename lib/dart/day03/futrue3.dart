void main(List<String> args) {
  Future f = Future(() {
    return "Hello Future";
  });

  f
      .then((res) => "Next Future 1")
      .then((res) {
        print(res);
        // return "Next Future 2";
        throw "Error in first then";
      })
      .then((res) {
        print(res);
        throw "Error in second then";
      })
      .catchError((err) {
        print("Caught error: $err");
        throw err; // Rethrow the error to be caught by the next catchError
      })
      .catchError((err) {
        print("Caught error in second catch: $err");
        throw err; //
      })
      .whenComplete(() {
        print("Future completed");
      });
}
