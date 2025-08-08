import 'visit.dart';

abstract class Animal {
  String _name;
  num _age;
  String _sound;
  double _weight;
  double _height;
  String _healthStatus;

  Animal({
    required String name,
    required num age,
    required String sound,
    required double weight,
    required double height,
    String healthStatus = 'سليم',
  }) : _name = name,
       _age = age,
       _weight = weight,
       _height = height,
       _healthStatus = healthStatus,
       _sound = sound;
  void printInfo() {
    print(
      'Name: $_name, Age: $_age, Sound: $_sound, Weight: $_weight kg, Height: $_height cm, Health: $_healthStatus.',
    );
  }

  set name(String? newName) {
    if (newName != null) {
      _name = newName;
    } else {
      print('empty name');
    }
  }

  String get name => _name;
  set age(num? newAge) {
    if (newAge != null && newAge > 0) {
      _age = newAge;
    } else {
      print('invalid age');
    }
  }

  num get age => _age;
  set sound(String? newSound) {
    if (newSound != null) {
      _sound = newSound;
    } else {
      print('empty sound');
    }
  }

  String get sound => _sound;
  double get weight => _weight;
  set weight(double newWeight) {
    if (newWeight > 0) {
      _weight = newWeight;
    } else {
      print('invalid weight');
    }
  }

  double get height => _height;
  set height(double newHeight) {
    if (newHeight > 0) {
      _height = newHeight;
    } else {
      print('invalid height');
    }
  }

  String get healthStatus => _healthStatus;
  set healthStatus(String newStatus) {
    if (newStatus.isNotEmpty) {
      _healthStatus = newStatus;
    } else {
      print('Invalid health status');
    }
  }

  showVisits(List<Visit> allVisits) {
    final myVisits = allVisits.where((v) => v.animal == this).toList();
    if (myVisits.isEmpty) {
      print('no visits');
    } else {
      for (var visit in myVisits) {
        print('Doctor : ${visit.doctor.name}');
        print('notes : ${visit.notes}');
      }
    }
  }
}
