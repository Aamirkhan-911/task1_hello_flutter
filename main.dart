import 'package:flutter/material.dart';

// The main entry point of our Flutter application.
void main() {
  runApp(const MyApp());
}

// The root widget of the application.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // App title that appears in the app switcher.
      title: 'Student Dashboard',
      // Disables the "Debug" banner in the top-right corner.
      debugShowCheckedModeBanner: false,
      // Setting a global theme for the entire app.
      theme: ThemeData(
        // The primary color swatch for the app (affects AppBar, etc.).
        primarySwatch: Colors.deepPurple,
        // The brightness of the theme.
        brightness: Brightness.light,
        // Define a visual density for a more compact layout.
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      // The home screen of our app, which is the StudentDashboard.
      home: StudentDashboard(),
    );
  }
}

// Data Model for a single task. This helps structure our data.
// Instead of just having loose text, we have a clear 'Task' object.
class Task {
  final String title;
  final String description;
  bool isCompleted; // This is 'bool' to easily track the state.

  Task({
    required this.title,
    required this.description,
    this.isCompleted = false,
  });
}

// The main screen for our dashboard. It's a StatefulWidget because
// the state of the tasks (completed/pending) can change.
class StudentDashboard extends StatefulWidget {
  const StudentDashboard({super.key});

  @override
  State<StudentDashboard> createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard> {
  // This is our list of static (dummy) tasks.
  // In a real app, this data would come from a database or an API.
  final List<Task> _tasks = [
    Task(title: 'Task 1: Setup Flutter', description: 'Install Flutter SDK and run the first app.', isCompleted: true),
    Task(title: 'Task 2: Learn Widgets', description: 'Understand StatelessWidget vs. StatefulWidget.', isCompleted: true),
    Task(title: 'Task 3: Build a Layout', description: 'Create a responsive layout using Column, Row, and ListView.'),
    Task(title: 'Task 4: State Management', description: 'Explore basic state management with setState().'),
    Task(title: 'Task 5: Final Project', description: 'Build a complete To-Do List application.'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // The AppBar at the top of the screen.
      appBar: AppBar(
        title: const Text('Student Task Dashboard'),
        centerTitle: true,
      ),
      // The body of our Scaffold will contain the list of tasks.
      // We use ListView.builder for efficient scrolling, especially with long lists.
      // It only builds the items that are visible on the screen.
      body: ListView.builder(
        // The number of items in our list.
        itemCount: _tasks.length,
        // The padding around the entire ListView.
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
        // The builder function that creates each item (widget) in the list.
        itemBuilder: (context, index) {
          // Get the specific task for the current index.
          final task = _tasks[index];
          // We return a custom TaskCard widget for each task.
          return TaskCard(
            task: task,
            // ⭐ Optional Challenge: This function is passed to the TaskCard
            // so that when the checkbox is tapped, the state of this
            // parent widget (StudentDashboard) is updated.
            onStatusChanged: (bool? newValue) {
              setState(() {
                task.isCompleted = newValue ?? false;
              });
            },
          );
        },
      ),
      // ⭐ Optional Challenge: Add a FloatingActionButton for "Add Task".
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // This is a dummy action. In a real app, this would open
          // a new screen or a dialog to add a new task.
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('"Add Task" button pressed!')),
          );
        },
        // The tooltip is shown on long press.
        tooltip: 'Add Task',
        // The icon inside the button.
        child: const Icon(Icons.add),
      ),
    );
  }
}

// A custom widget to display a single task. This keeps our code clean
// and organized. The StudentDashboard's ListView.builder will be much
// simpler because all the UI logic for a card is encapsulated here.
class TaskCard extends StatelessWidget {
  final Task task;
  // ⭐ Optional Challenge: Callback function to handle checkbox changes.
  final Function(bool?) onStatusChanged;

  const TaskCard({
    super.key,
    required this.task,
    required this.onStatusChanged,
  });

  @override
  Widget build(BuildContext context) {
    // Card widget provides a Material Design card with a shadow and rounded corners.
    return Card(
      // ⭐ Optional Challenge: Adds a shadow below the card.
      elevation: 4.0,
      // Margin provides space around the card.
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      // ⭐ Optional Challenge: Defines the shape with rounded corners.
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      // The child of the Card is a ListTile, which is great for this kind of layout.
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            // ⭐ Optional Challenge: A Checkbox to mark the task as complete.
            Checkbox(
              value: task.isCompleted,
              onChanged: onStatusChanged,
            ),
            const SizedBox(width: 10), // Spacing
            // Expanded widget takes up the remaining horizontal space in the Row.
            // This prevents text overflow issues if the description is long.
            Expanded(
              child: Column(
                // Aligns children to the start (left) of the column.
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Task Title
                  Text(
                    task.title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 5), // Adds a small space.
                  // Task Description
                  Text(
                    task.description,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10), // Spacing
            // A Chip to visually display the status (Pending/Completed).
            // It has different colors and icons based on the task's status.
            Chip(
              padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
              // The icon changes based on completion status.
              avatar: Icon(
                task.isCompleted ? Icons.check_circle : Icons.hourglass_empty,
                color: Colors.white,
                size: 20,
              ),
              // The label text also changes.
              label: Text(
                task.isCompleted ? 'Completed' : 'Pending',
                style: const TextStyle(color: Colors.white),
              ),
              // The background color of the chip changes.
              backgroundColor: task.isCompleted ? Colors.green : Colors.orange,
            ),
          ],
        ),
      ),
    );
  }
}
