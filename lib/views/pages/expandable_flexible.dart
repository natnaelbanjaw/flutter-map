import 'package:flutter/material.dart';
class ExpandableFlexible extends StatelessWidget {
  const ExpandableFlexible({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  AppBar(),
      body: Row(
        children: [
          Expanded(child: Container(
            color: Colors.teal,
            child: Text("hello"),
          )),
           Flexible(child: Container(
            color: Colors.orange,
            child: Text("hello user hi"),
          ))
        ],
      ),
    );
  }
}