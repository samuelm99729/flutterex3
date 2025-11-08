import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  // Updated journal categories
  final List<String> journalItems = [
    "Student Wellness Journal",
    "Kids Wellness",
    "Workplace Wellness",
    "Mental Health Tracker",
    "Fitness Journal",
    "Sleep & Rest Log",
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Mental Wellness Journal",
      home: Scaffold(
        appBar: AppBar(
          title: Text("Mental Wellness Journal"),
          backgroundColor: Colors.teal,
        ),
        body: Padding(
          padding: EdgeInsets.all(16),
          child: ListView.builder(
            itemCount: journalItems.length,
            itemBuilder: (context, index) {
              return Card(
                color: Colors.lightBlue[50],
                margin: EdgeInsets.symmetric(vertical: 8),
                child: ListTile(
                  title: Text(
                    journalItems[index],
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  trailing: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      foregroundColor: Colors.white,
                    ),
                    child: Text("Select"),
                    onPressed: () {
                      // Show Dialog when button is clicked
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text("Journal Selected"),
                          content: Text("You selected:\n${journalItems[index]}"),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text("OK"),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
