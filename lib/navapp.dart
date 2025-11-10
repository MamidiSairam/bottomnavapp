// ignore_for_file: use_key_in_widget_constructors, library_private_types_in_public_api

import 'package:flutter/material.dart';

class Navapp extends StatefulWidget {
  @override
  _NavappState createState() => _NavappState();
}

class _NavappState extends State<Navapp> {
  int index = 0;

  final pages = [
    Text("Home Page", style: TextStyle(fontSize: 22)),
    Text("Tasks Page", style: TextStyle(fontSize: 22)),
    Text("Profile Page", style: TextStyle(fontSize: 22)),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Bottom Navigation App"),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),

      body: Center(child: pages[index]),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        selectedItemColor: Colors.green,
        onTap: (value) {
          setState(() {
            index = value;  
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.task), label: "Tasks"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
