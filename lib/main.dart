import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

// STATIC: the home screen first
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Study Planner',
      home: const HomeScreen(),
    );
  }
}

// STATIC: the page where the student sees their study goals
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // STATIC: heading for showing the title of the app
      appBar: AppBar(
        title: const Text('My Study Planner'),
      ),
      // STATIC: main page for content(showing goals)
      body: Column(
        children: [
          // STATIC: heading above the list of goals
          const Text(
            'My Study Goals',
            style: TextStyle(fontSize: 24),
          ),
          // STATIC: display the study goals in a list
          const Card(
            child: ListTile(
              title: Text('Mathematics'),
              subtitle: Text('3 hours'),
            ),
          ),
          const Card(
            child: ListTile(
              title: Text('Programming'),
              subtitle: Text('5 hours'),
            ),
          ),
          const Card(
            child: ListTile(
              title: Text('English'),
              subtitle: Text('2 hours'),
            ),
          ),
        ],
      ),
      // STATIC: add button
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}