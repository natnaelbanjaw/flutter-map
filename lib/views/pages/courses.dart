import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:my_first_flutter_app/datas/classes/activity_class.dart';
import 'package:my_first_flutter_app/views/widgets/hero_widget.dart';

import 'package:http/http.dart' as http;

class Courses extends StatefulWidget {
  const Courses({super.key});

  @override
  State<Courses> createState() => _CoursesState();
}

class _CoursesState extends State<Courses> {
  late Future<Activity> activityFuture;

  @override
  void initState() {
    super.initState();
    activityFuture = getData();
  }

  Future<Activity> getData() async {
    var url = Uri.https('bored-api.appbrewery.com', '/random');
    // print(url);
    var response = await http.get(url);
    if (response.statusCode == 200) {
      // If the server did return a 200 OK response,
      // then parse the JSON.
      return Activity.fromJson(
          jsonDecode(response.body) as Map<String, dynamic>);
    } else {
      // If the server did not return a 200 OK response,
      // then throw an exception.
      throw Exception('Failed to load album');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(),
        body: FutureBuilder<Activity>(
          future: activityFuture,
          builder: (context, AsyncSnapshot snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(
                child: CircularProgressIndicator.adaptive(),
              );
            }
          
            if (snapshot.hasError) {
              return Center(
                child: Text('Error: ${snapshot.error}'),
              );
            }

            if (snapshot.hasData) {
              final activity = snapshot.data;

              return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.0),
                  child: SingleChildScrollView(
                      child: Column(
                    children: [
                      HeroWidget(
                        title: " Retrieved Data..",
                      ),
                        SizedBox(
              height: 50,
            ),
                      Text(activity.activity),
                    ],
                  )));
            } else {
              return Center(
                child: Text("No data"),
              );
            }
          },
        ));
  }
}
