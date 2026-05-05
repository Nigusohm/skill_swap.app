import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  final TextEditingController offerController = TextEditingController();
  final TextEditingController wantController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Your Skills")),

      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: offerController,
              decoration: InputDecoration(
                labelText: "Skill you offer",
              ),
            ),

            SizedBox(height: 10),

            TextField(
              controller: wantController,
              decoration: InputDecoration(
                labelText: "Skill you want",
              ),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, {
                  "offer": offerController.text,
                  "want": wantController.text,
                });
              },
              child: Text("Save"),
            )
          ],
        ),
      ),
    );
  }
}