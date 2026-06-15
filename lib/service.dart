import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:studentdirectoryapp/student.dart';

Future<void> AddStudent(
  String name,
  String rollc,
  String courc,
  BuildContext context,
) async {
  try {
    await FirebaseFirestore.instance.collection("Student data").add({
      "Name": name,
      "Course": courc,
      "Rollno": rollc,
    });
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("student added successfully")));
  } catch (e) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(e.toString())));
  }
}

Stream<QuerySnapshot> Getstudents() {
  return FirebaseFirestore.instance.collection("Student data").snapshots();
}

Future<void> Deletestudent(String id, BuildContext context) async {
  try {
    await FirebaseFirestore.instance
        .collection("Student data")
        .doc(id)
        .delete();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Student removed successfully")));
  } catch (e) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(e.toString())));
  }
}


Future<void> Updatestudent(String name,
  String rollc,
  String courc,
  String id,
  BuildContext context,)async{try {await FirebaseFirestore.instance.collection("Student data").doc(id).update({"Name": name,
      "Course": courc,
      "Rollno": rollc,});
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("updated successfully")));
  } catch (e) {ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(e.toString())));
    
  }}
 
  