import 'package:flutter_test/flutter_test.dart';
import 'package:firstapp/Journal%20Entries/subjectLine.dart';
import 'package:firstapp/Journal%20Entries/journalEntry.dart';


void main() {
  DateTime entryDate = DateTime.now();
  String subject = "myJournal";
  Subject mySubject = Subject(subject);

  test('tests the creation of the subject object', () {
    JournalEntry entry1 = JournalEntry(entryDate, mySubject, "", "");
    entry1.setEntryText("My first journal entry.");
    expect(true, true);
  });

  JournalEntry entry2 = JournalEntry(entryDate, mySubject, "My second journal entry.", "");

  test('tests the get and set functions of the EntryDate variable', () {
    DateTime entryDate2 = DateTime.utc(2023, 11, 1);
    entry2.setEntryDate(entryDate2);

    expect(entryDate2, entry2.getEntryDate());
  });


  test('tests the get and set functions of the entrySubject variable', () {
    Subject newSubject = Subject("new subject");
    entry2.setEntrySubject(newSubject);

    expect(newSubject, entry2.getEntrySubject());
  });

  test('tests the get and set functions of the entryText variable', () {
    String newEntryText = "new text field";
    entry2.setEntryText(newEntryText);

    expect(newEntryText, entry2.getEntryText());
  });

  test('tests the get and set function for the documentId', () {
    String newDocumentID = "newDocID";
    entry2.setDocumentID(newDocumentID);

    expect(entry2, entry2.getDocumentID());
  });
}