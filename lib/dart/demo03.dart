void main(){
   List list = [1,2,3,4,5];
   list.forEach((item){
     print(item);
   });

   List stu = [ "张三", "李四", "王五"];
   print(stu);

  //  stu.add("六六");
  //  print(stu);
  //  stu.remove("六六");
  //  print(stu);
  //  stu.addAll(["小六","小七", "小八"]);
  //  print(stu);

   stu.forEach((item){
     print(item);
   });

   stu.every((item){
      return item.length > 2;
   });
}