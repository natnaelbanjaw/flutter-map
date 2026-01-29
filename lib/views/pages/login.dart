import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:my_first_flutter_app/views/widget_tree.dart';

class Login extends StatefulWidget {
  const Login({super.key, required this.title});
  final String title;

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController controllerEmail = TextEditingController(text: "123");
  TextEditingController controllerPw = TextEditingController(text: "456");
  String confirmedEmail = "123";
  String confirmedPw = "456";
  @override
  // void initState() {
  //   print("init state");
  //   super.initState();
  // }

  void dispose() {
    controllerEmail.dispose();
    controllerPw.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double widthScreen = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: LayoutBuilder(
                builder: (context, BoxConstraints constraints) {
                  return FractionallySizedBox(
                    widthFactor: widthScreen > 500 ? 0.5 : 1.0,
                    child: Column(
                      children: [
                        Lottie.asset(
                            "Assets/lotties/Home 3d illustration.json"),
                        SizedBox(height: 20.0),
                        TextField(
                          controller: controllerEmail,
                          decoration: const InputDecoration(
                            hintText: "Email",
                            border: OutlineInputBorder(
                              borderRadius: const BorderRadius.all(
                                Radius.circular(15),
                              ),
                            ),
                          ),
                          onEditingComplete: () {
                            setState(() {});
                          },
                        ),
                        SizedBox(height: 10.0),
                        TextField(
                          controller: controllerPw,
                          decoration: const InputDecoration(
                            hintText: "Password",
                            border: OutlineInputBorder(
                              borderRadius: const BorderRadius.all(
                                Radius.circular(15),
                              ),
                            ),
                          ),
                          onEditingComplete: () {
                            setState(() {});
                          },
                        ),
                        SizedBox(height: 20.0),
                        FilledButton(
                          onPressed: () {
                            onPressedFunction();
                          },
                          child: Text(widget.title),
                          style: FilledButton.styleFrom(
                              minimumSize: Size(double.infinity, 40.0)),
                        ),
                        SizedBox(height: 60.0),
                      ],
                    ),
                  );
                },
              )),
        ),
      ),
    );
  }

  void onPressedFunction() {
    if (confirmedEmail == controllerEmail.text &&
        confirmedPw == controllerPw.text) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (context) {
            return WidgetTree();
          },
        ),
        (route) => false,
      );
    }
  }
}
