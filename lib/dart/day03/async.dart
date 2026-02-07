void main(List<String> args) {
  // test();
  test2();
}

void test() async {
  print("Start of async function");

  await Future.delayed(Duration(seconds: 2));
  print("Hello after 2 seconds");

  await Future.delayed(Duration(seconds: 3));
  print("Hello after 3 seconds");

  print("End of async function");
}

void test2() async {
  try {
    Future<String> f = Future.delayed(Duration(seconds: 2), () {
      // return "Hello Future";
      throw "Error in Future";
    });

    String res = await f;
    print(res);
  } catch (err) {
    print("Caught error: $err");
  } finally {
    print("Async function completed");
  }
}
