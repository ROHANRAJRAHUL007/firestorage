import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TextEditingController titlecontroller = TextEditingController();
  TextEditingController descontroller = TextEditingController();

  homeScreen(String title, String desc) async {
    if (title == "" && desc == "") {
      log("Enter Required fields");
    } else {
      FirebaseFirestore.instance
          .collection("user")
          .doc(title)
          .set({"title": title, "Desc": desc})
          .then((value) {
            log("Data Inserted");
          });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Heading")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            CircleAvatar(backgroundColor: Colors.amberAccent, radius: 100),
            SizedBox(height: 50),
            TextField(
              controller: titlecontroller,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Enter tittle",
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: descontroller,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Enter desc",
              ),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                homeScreen(
                  titlecontroller.text.toString(),
                  descontroller.text.toString(),
                );
              },
              child: Text("Save"),
            ),
          ],
        ),
      ),
    );
  }
}
