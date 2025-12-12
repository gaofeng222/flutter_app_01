import 'dart:math';

import 'package:flutter_app_01/dart/daY02/enum.dart';

class SpaceCraft {
  String name;
  DateTime? launchDate;

  int? get launchYear => launchDate?.year;

  SpaceCraft(this.name, this.launchDate) {
    // Constructor body.
  }

  void describe() {
    print('Spacecraft: $name');
    var launchDate = this.launchDate;
    if (launchDate != null) {
      int years = DateTime.now().difference(launchDate).inDays ~/ 365;
      print('Launched: $launchYear ($years years ago)');
    } else {
      print('Unlaunched');
    }
  }
}

void main() {
  // var voyager = SpaceCraft('Voyager I', DateTime(1977, 9, 5));
  // var voyager3 = SpaceCraft('Voyager III', DateTime(2021, 3, 4));
  // voyager.describe();
  // voyager3.describe();

  var data = PlanetType.values;
  print(PlanetType.terrestrial);

  final number = Random();
  print(number.nextInt(10));
}
