import 'package:flutter/material.dart';
import 'package:my_first_flutter_app/datas/notifier.dart';
import 'package:my_first_flutter_app/views/pages/welcome.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: SingleChildScrollView(
        child: Column(
          children: [
            CircleAvatar(
              radius: 50.0,
              backgroundImage: AssetImage("Assets/Images/profile.jpg"),
            ),
            ListTile(
              leading: Text("logout"),
              onTap: () {
                selectedPageNotifier.value = 0;
                Navigator.pushReplacement(context, MaterialPageRoute(
                  builder: (context) {
                    return Welcome();
                  },
                ));
              },
            ),
            Center(
              child: Text("Profile Page"),
            ),
          ],
        ),
      ),
    );
  }
}
