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

  // LOGIC: add all hours of all goals
  int get totalHours {
    return goals.fold(0, (sum, goal) {
      int hours = goal['hours'];
      return sum + hours;
    });
  }

  // LOGIC: count the goals that are done
  int get completedGoals {
    return goals.where((goal) {
      return goal['done'] == true;
    }).length;
  }

  // LOGI: count the goals that are not done
  int get remainingGoals {
    return goals.length - completedGoals;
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
          // STATIC: summary showing 3 card with total hours, completed goals and not completed goals
          Row(
            children: [
              Expanded(
                child: SummaryCard(title: 'Total hours', value: '$totalHours'),
              ),
              Expanded(
                child: SummaryCard(title: 'Completed', value: '$completedGoals'),
              ),
              Expanded(
                child: SummaryCard(title: 'Remaining', value: '$remainingGoals'),
              ),
            ],
          ),
          // STATIC: heading above the list of goals
          const Text(
            'My Study Goals', style: TextStyle(fontSize: 24),
          ),
          // STATIC: message shown when there are no goals
          if (goals.isEmpty)
            const Text('No goals to display. Start by adding your first goal'),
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

// STATIC: Card that displays summary with a number and a label
class SummaryCard extends StatelessWidget {
  final String title;
  final String value;

  const SummaryCard({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Text(value, style: const TextStyle(fontSize: 20)),
            Text(title),
          ],
        ),
      ),
    );
  }
}