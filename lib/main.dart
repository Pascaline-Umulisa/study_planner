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
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() {
    return HomeScreenState();
  }
}

class HomeScreenState extends State<HomeScreen> {
  // LOGIC: list of study goals
  List<Map> goals = [{'subject': 'Mathematics', 'hours': 3, 'done': false},{'subject': 'Programming', 'hours': 5, 'done': false},{'subject': 'English', 'hours': 2, 'done': false},
  ];

  // LOGIC: change a goal to done or  not done according to previous state
  void toggleGoal(int index) {
    setState(() {
      goals[index]['done'] = !goals[index]['done'];
    });
  }

  // LOGIC: remove a goal from the list
  void deleteGoal(int index) {
    setState(() {
      goals.removeAt(index);
    });
  }

  // LOGIC: add a goal to the list
  void addGoal() {
    setState(() {
      goals.add({'subject': 'New subject', 'hours': 1, 'done': false});
    });
  }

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
            'My Study Goals', style: TextStyle(fontSize: 24),
          ),
          // CONNECTION: the list shows the goals data
          Expanded(
            child: ListView.builder(
              itemCount: goals.length,
              itemBuilder: (context, index) {
                TextDecoration line = TextDecoration.none;
                if (goals[index]['done'] == true) {
                  line = TextDecoration.lineThrough;
                }

                return Card(
                  // CONNECTION: the checkbox and delete icon can change a goal in the list
                  child: ListTile(
                    title: Text(
                      goals[index]['subject'],style: TextStyle(decoration: line),
                    ),
                    leading: Checkbox(
                      value: goals[index]['done'],
                      onChanged: (value) {
                        toggleGoal(index);
                      },
                    ),subtitle: Text('${goals[index]['hours']} hours'),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () {
                        deleteGoal(index);
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      // STATIC: add button
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          addGoal();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}