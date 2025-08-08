import 'animal.dart';

class Cat extends Animal {
  Cat({
    required String name,
    required num age,
    required String sound,
    required double weight,
    required double height,
    String healthStatus = 'سليم',
  }) : super(
         name: name,
         age: age,
         sound: sound,
         weight: weight,
         height: height,
         healthStatus: healthStatus,
       );

  @override
  printInfo() {
    print(
      'Hello, my name is $name, I am $age years old, my sound is $sound, '
      'I weigh $weight kg, I am $height cm tall, and my health status is $healthStatus.',
    );
  }
}
