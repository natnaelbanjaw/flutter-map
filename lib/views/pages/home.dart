import 'package:flutter/material.dart';
import 'package:my_first_flutter_app/datas/constants.dart';
import 'package:my_first_flutter_app/views/pages/courses.dart';
import 'package:my_first_flutter_app/views/widgets/container_widget.dart';
import 'package:my_first_flutter_app/views/widgets/hero_widget.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> list = [
      KTitleAndDescription.title1,
      KTitleAndDescription.title2,
      KTitleAndDescription.title3,
      KTitleAndDescription.title4,
      KTitleAndDescription.title5,
      KTitleAndDescription.title6,
      KTitleAndDescription.title7,
      KTitleAndDescription.title8,
      KTitleAndDescription.title9,
      KTitleAndDescription.title10,
      KTitleAndDescription.title11,
      KTitleAndDescription.title12,
    ];

    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: SingleChildScrollView(
          child: Column(children: [
            SizedBox(height: 10.0,),
            HeroWidget(
              title: "FLutter Mapp ",
              nextPage: Courses(),
            ),
                       SizedBox(height: 5.0,),
            ...List.generate(list.length, (index) {
              return ContainerWidget(
                title: list.elementAt(index),
                description: "This is description.",
              );
            }),
          ]),
        )); 
  }
}