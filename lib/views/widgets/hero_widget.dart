import 'package:flutter/material.dart';

class HeroWidget extends StatelessWidget {
  const HeroWidget({super.key, required this.title, this.nextPage});

  final Widget? nextPage;
  final String title;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: nextPage != null
          ? () {
              Navigator.push(context, MaterialPageRoute(
                builder: (context) {
                  return nextPage!;
                },
              ));
            }
          : null,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Hero(
            tag: 'hero1',
            child: (ClipRRect(
              borderRadius: BorderRadius.circular(20.0),
              child: Image.asset("Assets/Images/bg.jpg"),
            )),
          ),
          FittedBox(
            child: Text(
              title,
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 50.0,
                  letterSpacing: 50.0,
                  color: const Color.fromARGB(244, 255, 255, 255)),
            ),
          )
        ],
      ),
    );
  }
}
