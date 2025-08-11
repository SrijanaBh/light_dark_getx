import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('GetX Tutorial on light dark theme'),
        backgroundColor: Colors.amberAccent,
      ),
      body: Column(
        children: [
          Card(
            child: ListTile(
              title: Text('GetX dialog alert'),
              subtitle: Text("GetX dialog box with message"),
              onTap: () {
                Get.defaultDialog(
                  title: 'Delete Chat',
                  titlePadding: EdgeInsets.all(20),
                  contentPadding: EdgeInsets.all(20),
                  //middleText: "Are you sure you want to delete this chat?",
                  //textConfirm: 'Yes',
                  //textCancel: 'No',
                  confirm: TextButton(
                    onPressed: () {
                      //Navigator.pop(context);
                      Get.back();
                    },
                    child: Text('Ok'),
                  ),
                  cancel: TextButton(
                    onPressed: () {
                      Get.back();
                    },
                    child: Text("Cancel"),
                  ),
                  content: Column(
                    children: [
                      Text("Deletion request recieved"),
                      Text("Deletion conformation recieved"),
                      Text("Deletion done"),
                    ],
                  ),
                );
              },
            ),
          ),
          Card(
            child: ListTile(
              title: Text('GetX Bottom Sheet alert'),
              subtitle: Text("Bottom Sheet alert with GetX"),
              onTap: () {
                Get.bottomSheet(
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.blue,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        ListTile(
                          leading: Icon(Icons.light_mode),
                          title: Text("Light Theme"),
                          onTap: () {
                            Get.changeTheme(ThemeData.light());
                          },
                        ),
                        ListTile(
                          leading: Icon(Icons.dark_mode),
                          title: Text("Dark Theme"),
                          onTap: () {
                            Get.changeTheme(ThemeData.dark());
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        onPressed: () {
          Get.snackbar(
            "Button Pressed",
            "Button Clicked Successfully",
            icon: Icon(Icons.add),
            onTap: (snap) {},
            mainButton: TextButton(
              onPressed: () {},
              child: Text('Click', selectionColor: Colors.black),
            ),
            backgroundColor: Colors.redAccent,
            snackPosition: SnackPosition.BOTTOM,
          );
        },
      ),
    );
  }
}
