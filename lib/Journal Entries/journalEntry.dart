import 'package:firstapp/Journal%20Entries/subjectLine.dart';

/*
  JournalEntry

  a class for representing journal entries
 */
class JournalEntry {

  late DateTime _entryDate;
  late Subject _entrySubject;
  late String _entryText;
  late String _documentID;

  /*Object constructor

  entryDate: date of the journal entry
  entrySubject: subject of the journal entry
  entryText: journal entry text itself
  */
  JournalEntry (DateTime entryDate, Subject entrySubject, String entryText, String documentID) {
    this._entryDate = entryDate;
    this._entrySubject = entrySubject;
    this._entryText = entryText;
    this._documentID = documentID;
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

  /* getEntryText

  returns the text of the journal entry as a String
  @return String entryText
  */
  String getEntryText() {
    return _entryText;
  }

  //add to main


  /* setEntryText

  sets the text of the journal entry as a String
  @param String entryText
  */
  void setEntryText(String entryText) {
    this._entryText = entryText;
  }

  /* getEntryText

  returns the documentID of the journal entry on the firestore as a String
  @return String entryText
  */
  String getDocumentID() {
    return this._documentID;
  }

  /* setDocumentID

  sets the the documentID of the journal entry on the firestore as a String
  @param String entryText
  */
  void setDocumentID(String documentID) {
    this._documentID = documentID;
  }

  /* toString

  returns the journal entry as a String in the format (entryDate : entrySubject : entryText)
  @param returns the string in the format above
   */
  String toString() {
    return (this._entryDate.toString()+ ":" + this._entrySubject.getSubject() + ":" + this.getEntryText());
  }
}
