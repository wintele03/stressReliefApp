import 'package:flutter_test/flutter_test.dart';
import 'package:firstapp/Journal%20Entries/subjectLine.dart';

void main() {
  String subject = "myJournal";

  test('tests the creation of the subject object', () {
    Subject mySubject = Subject(subject);

    expect(mySubject.getSubject(), subject);
  });

  test('tests the get and set function of the subject variable', () {
    Subject subject2 = Subject(subject);
    String newSubject = "new subject";
    subject2.setSubject(newSubject);

    expect(subject2.getSubject(), newSubject);
  });
}

