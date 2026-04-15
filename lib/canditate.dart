import 'person.dart';

class Candidate extends Person {
  int _votes = 0;

  Candidate(super.name);

  void addVote() {
    _votes++;
  }

  int get votes => _votes;

  @override
  void displayInfo() {
    print("$name : $_votes votes");
  }
}