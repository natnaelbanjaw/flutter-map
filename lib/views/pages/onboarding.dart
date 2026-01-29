import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:my_first_flutter_app/datas/constants.dart';
import 'package:my_first_flutter_app/views/pages/login.dart';

class Onboarding extends StatelessWidget {
  const Onboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                Lottie.asset("Assets/lotties/Welcome screen animation.json"),
                SizedBox(height: 40.0),
                Text("Welcome to FLutter Map.", style: KtextStyle.KDescriptionTextStyle, textAlign: TextAlign.justify,),
                                SizedBox(height: 10.0),
                FilledButton(
                  onPressed: () {
                     Navigator.push(context, MaterialPageRoute(
                        builder: (context) {
                          return Login(
                            title: "Register",
                          );
                        },
                      ));
                  },
                  child: Text("Next"),
                  style: FilledButton.styleFrom(
                      minimumSize: Size(double.infinity, 40.0)),
                ),
                SizedBox(height: 60.0),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
