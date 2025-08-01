import 'package:get/get.dart';

class CounterController extends GetxController{
  var count = 100.obs;
  increment() => count++;
  resetCount() => count.value = 0;
}