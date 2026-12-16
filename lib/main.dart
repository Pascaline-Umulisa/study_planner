import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

// STATIC: the main app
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

// STATIC: the home screen
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // STATIC: app bar
      appBar: AppBar(
        title: const Text('My Study Planner'),
      ),
      // STATIC: heading
      body: Column(
        children: [
          const Text(
            'My Study Goals',
            style: TextStyle(fontSize: 24),
          ),
          // STATIC: goal cards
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
      // STATIC: floating button
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
}