//import 'package:firstapp/subjectLine.dart';

//TODO: if there's time look into: https://pub.dev/packages/scribble

/*
  JournalEntry

  a class for representing journal entries
 */
class JournalEntry {

  late DateTime _entryDate;
  //late Subject _entrySubject;
  late String _entryText;

  /*Object constructor

  entryDate: date of the journal entry
  entrySubject: subject of the journal entry
  entryText: journal entry text itself
  */
  JournalEntry (DateTime entryDate, /*Subject entrySubject,*/ String entryText) {
    this._entryDate = entryDate;
    //this._entrySubject = entrySubject;
    this._entryText = entryText;
  }

  /* getEntryDate

  returns date of the journal entry as a DateTime object (as it is a private variable)
  @return DateTime entryDate
  */
  DateTime getEntryDate() {
    return _entryDate;
  }


  /* setEntryDate

  sets the date of the journal entry as a DateTime object (as it is a private variable)
  @param DateTime entryDate
  */
  void setEntryDate(DateTime entryDate) {
    this._entryDate = entryDate;
  }

  /* getEntrySubject
/*
  returns the entry subject of the journal entry as a Subject object
  @return Subject entrySubject
  */
  Subject getEntrySubject() {
    return _entrySubject;
  }

  /* setEntrySubject

  set the entry subject of the journal entry as a Subject object
  @param Subject entrySubject
  */
  void setEntrySubject(Subject entrySubject) {
    this._entrySubject = entrySubject;
  }
*/

  /* getEntryText

  returns the text of the journal entry as a String
  @return String entryText
  */
  String getEntryText() {
    return _entryText;
  }


  /* setEntryText

  sets the text of the journal entry as a String
  @param String entryText
  */
  void setEntryText(String entryText) {
    this._entryText = entryText;
  }
}
