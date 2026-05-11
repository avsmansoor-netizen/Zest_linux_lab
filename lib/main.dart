import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Zest Linux Lab',
      theme: ThemeData.dark(),
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  final List<Widget> screens = [
    DashboardScreen(),
    CoursesScreen(),
    LabScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: selectedIndex,
            onDestinationSelected: (index) {
              setState(() {
                selectedIndex = index;
              });
            },
            labelType: NavigationRailLabelType.all,
            destinations: [
              NavigationRailDestination(
                icon: Icon(Icons.home),
                label: Text('Dashboard'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.book),
                label: Text('Courses'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.terminal),
                label: Text('Lab'),
              ),
            ],
          ),
          Expanded(
            child: screens[selectedIndex],
          ),
        ],
      ),
    );
  }
}

// DASHBOARD
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "Welcome to Zest Linux Lab 🚀",
        style: TextStyle(fontSize: 24),
      ),
    );
  }
}

// COURSES
class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "Courses Coming Soon 📚",
        style: TextStyle(fontSize: 24),
      ),
    );
  }
}

// LAB (Terminal UI)
class LabScreen extends StatefulWidget {
  const LabScreen({super.key});

  @override
  _LabScreenState createState() => _LabScreenState();
}

class _LabScreenState extends State<LabScreen> {
  String output = "";
  TextEditingController controller = TextEditingController();

  void runCommand() {
    String cmd = controller.text;

    setState(() {
      if (cmd == "ls") {
        output = "file1.txt  file2.txt";
      } else if (cmd == "pwd") {
        output = "/home/user";
      } else {
        output = "Command not found";
      }
    });

    controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Linux Terminal", style: TextStyle(fontSize: 20)),
          SizedBox(height: 20),
          TextField(
            controller: controller,
            decoration: InputDecoration(
              border: OutlineInputBorder(),
              hintText: "Enter command (try ls or pwd)",
            ),
            onSubmitted: (_) => runCommand(),
          ),
          SizedBox(height: 20),
          Text("Output:"),
          SizedBox(height: 10),
          Text(output, style: TextStyle(color: Colors.green)),
        ],
      ),
    );
  }
}