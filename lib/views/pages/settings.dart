import 'package:flutter/material.dart';
import 'package:my_first_flutter_app/views/pages/expandable_flexible.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(useMaterial3: true),
      home: Settings(title: ""),
    );
  }
}

class Settings extends StatefulWidget {
  const Settings({super.key, required this.title});

  final String title;

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  final TextEditingController controller = TextEditingController();

  bool? isChecked = false;
  bool isSwitched = false;
  double sliderValue = 0.0;

  String menuItem = 'e1';

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      duration: Duration(seconds: 2),
                      content: Text("You tapped on snap bar!"),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
                child: const Text("snack bar"),
              ),
              Divider(
                color: Colors.teal,
                thickness: 2.0,
                endIndent: 200.0,
              ),
              ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog.adaptive(
                        title: Text("Alert title"),
                        content: Text("Alert content"),
                        actions: [
                          FilledButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: Text("close"),
                          )
                        ],
                      );
                    },
                  );
                },
                child: const Text("alert dialog"),
              ),

              FilledButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(
                      builder: (context) {
                        return ExpandableFlexible();
                      },
                    ));
                  },
                  child: Text("Filled Button")),

              OutlinedButton(onPressed: () {}, child: Text("outlined button")),

              CloseButton(),
              BackButton(),

              /// 🔽 DROPDOWN
              DropdownButton<String>(
                value: menuItem,
                isExpanded: true,
                items: const [
                  DropdownMenuItem(
                    value: 'e1',
                    child: Text("Element 1"),
                  ),
                  DropdownMenuItem(
                    value: 'e2',
                    child: Text("Element 2"),
                  ),
                ],
                onChanged: (String? value) {
                  setState(() {
                    menuItem = value!;
                  });
                },
              ),

              const SizedBox(height: 20),

              /// 📝 TEXT FIELD
              TextField(
                controller: controller,
                decoration: const InputDecoration(
                  labelText: "Enter text",
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) {
                  setState(() {});
                },
              ),

              const SizedBox(height: 10),
              Text("Typed text: ${controller.text}"),

              const SizedBox(height: 20),

              /// ☑️ CHECKBOX
              CheckboxListTile(
                tristate: true,
                title: const Text("Enable option"),
                value: isChecked,
                onChanged: (bool? value) {
                  setState(() {
                    isChecked = value;
                  });
                },
              ),

              /// 🔘 SWITCH
              SwitchListTile(
                title: const Text("Enable switch"),
                value: isSwitched,
                onChanged: (bool value) {
                  setState(() {
                    isSwitched = value;
                  });
                },
              ),

              const SizedBox(height: 20),

              /// 🎚 SLIDER
              Slider(
                value: sliderValue,
                max: 10.0,
                divisions: 10,
                label: sliderValue.toStringAsFixed(1),
                onChanged: (double value) {
                  setState(() {
                    sliderValue = value;
                  });
                },
              ),

              Text("Slider value: $sliderValue"),

              const SizedBox(height: 20),

              /// 👆 GESTURE
              GestureDetector(
                onTap: () {
                  debugPrint("Container tapped");
                },
                child: Container(
                  height: 40,
                  width: double.infinity,
                  alignment: Alignment.center,
                  color: Colors.blueGrey,
                  child: const Text("Tap Me"),
                ),
              ),

              const SizedBox(height: 20),

              /// 🔘 BUTTONS
              Row(
                children: [
                  OutlinedButton(
                    onPressed: () {},
                    child: const Text("Outlined"),
                  ),
                  const SizedBox(width: 10),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
