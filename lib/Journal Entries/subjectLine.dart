/* Subject

   represents a subject line for journal entry, works with the firebase
*/

class Subject {

  late String _entrySubject;

  //add to main


  /* Constructor

  @param String subject
  */
  Subject(String subject) {
    this._entrySubject = subject;
  }

  /* getSubject

  returns the subject as a string
  @return String entrySubject
  */
  String getSubject() {
    return _entrySubject;
  }


  /*
  sets the value of subject as a string
  @param String subject
  */
  void setSubject(String subject) {
    this._entrySubject = subject;
  }
}