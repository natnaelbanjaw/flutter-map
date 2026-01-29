import 'package:flutter/material.dart';
import 'package:my_first_flutter_app/datas/constants.dart';
import 'package:my_first_flutter_app/datas/notifier.dart';
import 'package:my_first_flutter_app/views/pages/home.dart';
import 'package:my_first_flutter_app/views/pages/settings.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'pages/profile.dart';
import 'widgets/navbar_widget.dart';

List<Widget> pages = [Home(), Profile()];

class WidgetTree extends StatelessWidget {
  const WidgetTree({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("My App"),
          actions: [
            IconButton(
              onPressed: () async {
                isDarkModeNotifier.value = !isDarkModeNotifier.value;
                final SharedPreferences prefs = await SharedPreferences.getInstance();
                await prefs.setBool(KConstants.themeModeKey, isDarkModeNotifier.value);
              
              },
              icon: ValueListenableBuilder(
                valueListenable: isDarkModeNotifier,
                builder: (context, isDarkMode, child) {
                  return Icon(isDarkMode ? Icons.dark_mode : Icons.light_mode);
                },
              ),
            ),
            IconButton(                                         
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(
                    builder: (context) {
                      return Settings(title: "Settings");
                    },
                  ));
                },
                icon: Icon(Icons.settings))
          ],
        ),
        body: SingleChildScrollView(
          child: ValueListenableBuilder(
            valueListenable: selectedPageNotifier,
            builder: (context, selectedPage, child) {
              return pages.elementAt(selectedPage);
            },
          ),
        ),
        bottomNavigationBar: NavbarWidget());
  }
}
