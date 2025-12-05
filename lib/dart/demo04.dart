void main(){
  dynamic free = "字符创";

  free = 123;
  free = true;
  free = 1.23;
  free = [1,2,3];
  free.toString().startsWith("1");
  print(free);
}