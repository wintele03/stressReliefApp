import 'package:firstapp/subjectLine.dart';

class JournalEntry {

  late DateTime _entryDate;
  late Subject _entrySubject;
  late String _entryText;

  JournalEntry (DateTime entryDate, Subject entrySubject, String entryText) {
    this._entryDate = entryDate;
    this._entrySubject = entrySubject;
    this._entryText = entryText;
  }

  DateTime getEntryDate() {
    return _entryDate;
  }

  void setEntryDate(DateTime entryDate) {
    this._entryDate = entryDate;
  }

  Subject getEntrySubject() {
    return _entrySubject;
  }

  void setEntrySubject(Subject entrySubject) {
    this._entrySubject = entrySubject;
  }

  String getEntryText() {
    return _entryText;
  }

  void setEntryText(String entryText) {
    this._entryText = entryText;
  }
}
