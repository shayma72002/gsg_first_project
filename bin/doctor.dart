import 'visit.dart';
import 'animal.dart';

class Doctor {
  String _name;
  List<Visit> _visits = [];
  Doctor({required String name}) : _name = name;
  get name => _name;
  get visits => _visits;
  addVisit(Animal animal, String notes) {
    final visit = Visit(animal: animal, doctor: this, notes: notes);
    _visits.add(visit);
  }

  showVisits() {
    for (var visit in _visits) {
      print('animal :  ${visit.animal.name}');
      print('age :  ${visit.animal.age}');
      print('sound :  ${visit.animal.sound}');
      print('notes :  ${visit.notes}');
    }
  }
}
