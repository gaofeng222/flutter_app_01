void main(){
  Future f = new Future(() {
    return "hello world";
  });

  // f.then(
  //   (value) {
  //     print(value);
  //     throw "error";
  //   }
  // ).catchError(
  //   (error) {
  //     print(error);
  //   }
  // );

  showName("zhansgan");
}

void showName (name) async {
  try {
    String result = await Future.delayed(new Duration(seconds: 2), () {
      // print(name);
      return "hello $name";
    });
    print(result);
  } catch (e) {
    
  }
}