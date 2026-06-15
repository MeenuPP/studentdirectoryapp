import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:studentdirectoryapp/service.dart';

class Student extends StatefulWidget {
  @override
  State<Student> createState() => _StudentState();
}

class _StudentState extends State<Student> {
  TextEditingController name = TextEditingController();

  TextEditingController rollc = TextEditingController();

  TextEditingController courc = TextEditingController();

  void editbox(DocumentSnapshot doc) {
    name.text = doc["Name"];
    rollc.text = doc["Rollno"];
    courc.text = doc["Course"];
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Column(
          children: [
            Text(
              "Update Student Info",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            TextField(controller: name),
            TextField(controller: rollc),
            TextField(controller: courc),
            SizedBox(height: 15),
            ElevatedButton(
              style: ElevatedButton.styleFrom(minimumSize: Size(300, 60),
                backgroundColor: const Color.fromARGB(255, 137, 96, 145),
                foregroundColor: Colors.black,
              ),
              onPressed: () {Updatestudent(name.text, rollc.text, courc.text,doc.id, context);
              },
              child: Text("update"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder(
        stream: Getstudents(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: Text("no data"));
          }
          final data = snapshot.data!.docs;

          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(data[index]["Name"]),
                subtitle: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(data[index]["Rollno"]),
                    Text(data[index]["Course"]),
                  ],
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      onPressed: () {
                        editbox(data[index]);
                      },
                      icon: Icon(Icons.edit),
                    ),
                    IconButton(
                      onPressed: () {
                        Deletestudent(data[index].id, context);
                      },
                      icon: Icon(Icons.delete),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Center(child: Text("Student Directory ")),
        backgroundColor: const Color.fromARGB(211, 88, 88, 110),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                title: Text("Add student"),
                content: Column(
                  mainAxisSize: .min,
                  children: [
                    TextField(
                      controller: name,
                      decoration: InputDecoration(
                        hintText: "Student name",
                        fillColor: Colors.white,
                        filled: true,
                      ),
                    ),
                    TextField(
                      controller: rollc,
                      decoration: InputDecoration(
                        hintText: "Roll no",
                        fillColor: Colors.white,
                        filled: true,
                      ),
                    ),
                    TextField(
                      controller: courc,
                      decoration: InputDecoration(
                        hintText: "Course",
                        fillColor: Colors.white,
                        filled: true,
                      ),
                    ),
                    SizedBox(height: 15),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(
                          255,
                          167,
                          114,
                          176,
                        ),
                        foregroundColor: const Color.fromARGB(255, 15, 15, 15),
                      ),
                      onPressed: () {
                        AddStudent(name.text, rollc.text, courc.text, context);
                        name.clear();
                        rollc.clear();
                        courc.clear();
                      },
                      child: Text("Add"),
                    ),
                  ],
                ),
              );
            },
          );
        },
        child: Icon(Icons.add),
        backgroundColor: const Color.fromARGB(255, 155, 107, 169),
      ),
    );
  }
}
