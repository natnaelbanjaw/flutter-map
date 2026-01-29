import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:my_first_flutter_app/views/pages/login.dart';
import 'package:my_first_flutter_app/views/pages/onboarding.dart';

class Welcome extends StatelessWidget {
  const Welcome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Lottie.asset("Assets/lotties/Home 3d illustration.json"),
                FittedBox(
                  child: Text(
                    'Flutter Mapp',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 50.0,
                      letterSpacing: 50.0,
                    ),
                  ),
                ),
                SizedBox(height: 50),
                FilledButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(
                      builder: (context) {
                        return Onboarding();
                      },
                    ));
                  },
                  child: Text("Get Started"),
                  style: FilledButton.styleFrom(
                      minimumSize: Size(double.infinity, 40.0)),
                ),
                TextButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(
                        builder: (context) {
                          return Login(
                            title: "Login",
                          );
                        },
                      ));
                    },
                    child: Text("Login"),
                    style: TextButton.styleFrom(
                        minimumSize: Size(double.infinity, 40.0)))
              ],
            ),
          ),
        ),
      ),
    );
  }
}
