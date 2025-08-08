import 'animal.dart';
import 'doctor.dart';

class Visit {
  Animal _animal;
  Doctor _doctor;
  String _notes;
  Visit({required Animal animal, required Doctor doctor, required String notes})
    : _animal = animal,
      _doctor = doctor,
      _notes = notes;
  Animal get animal => _animal;
  String get notes => _notes;
  Doctor get doctor => _doctor;
}
