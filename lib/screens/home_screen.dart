import 'package:flutter/material.dart';
import '../models/user.dart';
import 'profile_screen.dart';
import 'chat_screen.dart';

class HomeScreen extends StatefulWidget {
  final String currentUser;

  HomeScreen({required this.currentUser});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<UserModel> users = [];

  void addUser(String offer, String want) {
    setState(() {
      users.add(UserModel(
        name: widget.currentUser,
        offer: offer,
        want: want,
      ));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Matches"),
      ),

      body: users.isEmpty
          ? Center(child: Text("No users yet"))
          : ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];

                return Card(
                  margin: EdgeInsets.all(10),
                  child: ListTile(
                    title: Text(user.name),
                    subtitle: Text(
                        "Offers: ${user.offer}\nWants: ${user.want}"),

                    trailing: Icon(Icons.chat),

                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              ChatScreen(userName: user.name),
                        ),
                      );
                    },
                  ),
                );
              },
            ),

      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ProfileScreen(),
            ),
          );

          if (result != null) {
            addUser(result["offer"], result["want"]);
          }
        },
        child: Icon(Icons.add),
      ),
    );
  }
}