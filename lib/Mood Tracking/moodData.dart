
import 'package:cloud_firestore/cloud_firestore.dart';

class moodData {
List<double> NAtotal = [.01,.01,.01,.01,.01,.01];
List<double> WHtotal = [.01,.01,.01,.01,.01,.01];
List<double> Rtotal = [.01,.01,.01,.01,.01,.01];
List<double> Swtotal = [.01,.01,.01,.01,.01,.01];
List<double> WLtotal = [.01,.01,.01,.01,.01,.01];
List<double> Sptotal = [.01,.01,.01,.01,.01,.01];
List<double> Htotal = [.01,.01,.01,.01,.01,.01];
List<double> Stotal = [.01,.01,.01,.01,.01,.01];
List<double> Mtotal = [.01,.01,.01,.01,.01,.01];
List<double> Gtotal = [.01,.01,.01,.01,.01,.01];
List<double> Etotal = [.01,.01,.01,.01,.01,.01];
List<double> Btotal = [.01,.01,.01,.01,.01,.01];
List<double> MoodTotal = [.01,.01,.01,.01,.01,.01];
List<double> ActTotal = [.01,.01,.01,.01,.01,.01];
  Future<void> getData() async{

    NAtotal = [.01,.01,.01,.01,.01,.01];
    WHtotal = [.01,.01,.01,.01,.01,.01];
    Rtotal = [.01,.01,.01,.01,.01,.01];
    Swtotal = [.01,.01,.01,.01,.01,.01];
    WLtotal = [.01,.01,.01,.01,.01,.01];
    Sptotal = [.01,.01,.01,.01,.01,.01];
    Htotal = [.01,.01,.01,.01,.01,.01];
    Stotal = [.01,.01,.01,.01,.01,.01];
    Mtotal = [.01,.01,.01,.01,.01,.01];
    Gtotal = [.01,.01,.01,.01,.01,.01];
    Etotal = [.01,.01,.01,.01,.01,.01];
    Btotal = [.01,.01,.01,.01,.01,.01];

    await FirebaseFirestore.instance.collection("moods").get().then(
            (querySnapshot) {
          for (var docSnapshot in querySnapshot.docs) {
            if (docSnapshot.get("activity") == "No Activity") {
              if (docSnapshot.get("mood") == "Happy") {
                NAtotal[0]++;
                Htotal[0]++;
              }
              else if (docSnapshot.get("mood") == "Sad") {
                NAtotal[1]++;
                Stotal[0]++;
              }
              else if (docSnapshot.get("mood") == "Mad") {
                NAtotal[2]++;
                Mtotal[0]++;
              }
              else if (docSnapshot.get("mood") == "Goofy") {
                NAtotal[3]++;
                Gtotal[0]++;
              }
              else if (docSnapshot.get("mood") == "Exhausted") {
                NAtotal[4]++;
                Etotal[0]++;
              }
              else {
                NAtotal[5]++;
                Btotal[0]++;
              }
            }
            else if (docSnapshot.get("activity") == "Walking/Hiking") {
              if (docSnapshot.get("mood") == "Happy") {
                WHtotal[0]++;
                Htotal[1]++;
              }
              else if (docSnapshot.get("mood") == "Sad") {
                WHtotal[1]++;
                Stotal[1]++;
              }
              else if (docSnapshot.get("mood") == "Mad") {
                WHtotal[2]++;
                Mtotal[1]++;
              }
              else if (docSnapshot.get("mood") == "Goofy") {
                WHtotal[3]++;
                Gtotal[1]++;
              }
              else if (docSnapshot.get("mood") == "Exhausted") {
                WHtotal[4]++;
                Etotal[1]++;
              }
              else {
                WHtotal[5]++;
                Btotal[1]++;
              }
            }
            else if (docSnapshot.get("activity") == "Running") {
              if (docSnapshot.get("mood") == "Happy") {
                Rtotal[0]++;
                Htotal[2]++;
              }
              else if (docSnapshot.get("mood") == "Sad") {
                Rtotal[1]++;
                Stotal[2]++;
              }
              else if (docSnapshot.get("mood") == "Mad") {
                Rtotal[2]++;
                Mtotal[2]++;
              }
              else if (docSnapshot.get("mood") == "Goofy") {
                Rtotal[3]++;
                Gtotal[2]++;
              }
              else if (docSnapshot.get("mood") == "Exhausted") {
                Rtotal[4]++;
                Etotal[2]++;
              }
              else {
                Rtotal[5]++;
                Btotal[2]++;
              }
            }
            else if (docSnapshot.get("activity") == "Swimming") {
              if (docSnapshot.get("mood") == "Happy") {
                Swtotal[0]++;
                Htotal[3]++;
              }
              else if (docSnapshot.get("mood") == "Sad") {
                Swtotal[1]++;
                Stotal[3]++;
              }
              else if (docSnapshot.get("mood") == "Mad") {
                Swtotal[2]++;
                Mtotal[3]++;
              }
              else if (docSnapshot.get("mood") == "Goofy") {
                Swtotal[3]++;
                Gtotal[3]++;
              }
              else if (docSnapshot.get("mood") == "Exhausted") {
                Swtotal[4]++;
                Etotal[3]++;
              }
              else {
                Swtotal[5]++;
                Btotal[3]++;
              }
            }
            else if (docSnapshot.get("activity") == "Weight Lifting") {
              if (docSnapshot.get("mood") == "Happy") {
                WLtotal[0]++;
                Htotal[4]++;
              }
              else if (docSnapshot.get("mood") == "Sad") {
                WLtotal[1]++;
                Stotal[4]++;
              }
              else if (docSnapshot.get("mood") == "Mad") {
                WLtotal[2]++;
                Mtotal[4]++;
              }
              else if (docSnapshot.get("mood") == "Goofy") {
                WLtotal[3]++;
                Gtotal[4]++;
              }
              else if (docSnapshot.get("mood") == "Exhausted") {
                WLtotal[4]++;
                Etotal[4]++;
              }
              else {
                WLtotal[5]++;
                Btotal[4]++;
              }
            }
            else {
              if (docSnapshot.get("mood") == "Happy") {
                Sptotal[0]++;
                Htotal[5]++;
              }
              else if (docSnapshot.get("mood") == "Sad") {
                Sptotal[1]++;
                Stotal[5]++;
              }
              else if (docSnapshot.get("mood") == "Mad") {
                Sptotal[2]++;
                Mtotal[5]++;
              }
              else if (docSnapshot.get("mood") == "Goofy") {
                Sptotal[3]++;
                Gtotal[5]++;
              }
              else if (docSnapshot.get("mood") == "Exhausted") {
                Sptotal[4]++;
                Etotal[5]++;
              }
              else {
                Sptotal[5]++;
                Btotal[5]++;
              }
            }
          }
        }
    );
    MoodTotal = [sum(Htotal), sum(Stotal), sum(Mtotal), sum(Gtotal), sum(Etotal), sum(Btotal)];
    ActTotal = [sum(NAtotal), sum(WHtotal), sum(Rtotal), sum(Swtotal), sum(WLtotal), sum(Sptotal)];
  }

  double sum(List<double> list){
    double total = 0;
    for(int i = 0; i < list.length; i++){
      total += list[i];
    }
    return total;
  }
}