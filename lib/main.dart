import 'package:material_ui/material_ui.dart';
import 'database_helper.dart';

// LOGIC: open the database first, then start the app
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDatabase();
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
  List<Map> goals = [];

  // LOGIC: load the saved goals when the page opens
  @override
  void initState() {
    super.initState();
    loadGoals();
  }

  // LOGIC: read the goals from the database and show them
  void loadGoals() async {
    List<Map> savedGoals = await getGoals();
    setState(() {
      goals = savedGoals;
    });
  }

  // LOGIC: change a goal to done or  not done according to previous state
  void toggleGoal(int index) async {
    setState(() {
      goals[index]['done'] = !goals[index]['done'];
    });

    await updateGoal(goals[index]['id'], goals[index]['done']);
  }

  // LOGIC: remove a goal from the list
  void removeGoal(int index) async {
    int id = goals[index]['id'];

    setState(() {
      goals.removeAt(index);
    });

    await deleteGoal(id);
  }

  // LOGIC: open the add goal page and save the goal it sends back
  void addGoal() async {
    Map? newGoal = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) {
        return const AddGoalScreen();
      }),
    );

    if (newGoal != null) {
      int id = await insertGoal(newGoal);
      newGoal['id'] = id;

      setState(() {
        goals.add(newGoal);
      });
    }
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
                        removeGoal(index);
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

// STATIC: the page where the student types a new goal
class AddGoalScreen extends StatefulWidget {
  const AddGoalScreen({super.key});

  @override
  State<AddGoalScreen> createState() {
    return AddGoalScreenState();
  }
}

class AddGoalScreenState extends State<AddGoalScreen> {
  // LOGIC: hold the text the student types
  TextEditingController subjectController = TextEditingController();
  TextEditingController hoursController = TextEditingController();

  // LOGIC: error message shown when the input is wrong
  String errorMessage = '';

  // LOGIC: Clear controllers when the page is closed
  @override
  void dispose() {
    subjectController.dispose();
    hoursController.dispose();
    super.dispose();
  }

  // LOGIC: make a goal from what was typed and send it back to the first page
  void saveGoal() {
    String subject = subjectController.text;
    int? hours = int.tryParse(hoursController.text);

    if (subject.isEmpty) {
      setState(() {
        errorMessage = 'Please enter a subject';
      });
      return;
    }

    if (hours == null || hours <= 0) {
      setState(() {
        errorMessage = 'Hours must be number greater than 0';
      });
      return;
    }

    Map goal = {'subject': subject, 'hours': hours, 'done': false};
    Navigator.pop(context, goal);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // STATIC: top bar showing the page name
      appBar: AppBar(
        title: const Text('Add Goal'),
      ),
      // STATIC: boxes where the student types the subject and the hours
      body: Column(
        children: [
          TextField(
            controller: subjectController,
            decoration: const InputDecoration(labelText: 'Subject'),
          ),
          TextField(
            controller: hoursController,
            decoration: const InputDecoration(labelText: 'Hours'),
          ),
          Text(
            errorMessage,
            style: const TextStyle(color: Colors.red),
          ),
          ElevatedButton(
            onPressed: () {
              saveGoal();
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}