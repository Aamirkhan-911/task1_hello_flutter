import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Role-Based Navigation Demo',
      debugShowCheckedModeBanner: false,

      // 1️⃣ Define Named Routes
      initialRoute: '/login',
      routes: {
        '/login': (context) => LoginScreen(),
        '/admin': (context) => AdminDashboard(),
        '/instructor': (context) => InstructorDashboard(),
        '/student': (context) => StudentDashboard(),
      },
    );
  }
}

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  String? selectedRole; // Variable to store selected role

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login Screen'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Role Selection Dropdown
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                labelText: 'Select Role',
                border: OutlineInputBorder(),
              ),
              value: selectedRole,
              items: const [
                DropdownMenuItem(value: 'Admin', child: Text('Admin')),
                DropdownMenuItem(value: 'Instructor', child: Text('Instructor')),
                DropdownMenuItem(value: 'Student', child: Text('Student')),
              ],
              onChanged: (value) {
                setState(() {
                  selectedRole = value;
                });
              },
            ),
            const SizedBox(height: 20),

            // Login Button
            ElevatedButton(
              onPressed: () {
                if (selectedRole == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Please select a role')),
                  );
                  return;
                }

                // 2️⃣ Navigate Based on Role
                if (selectedRole == 'Admin') {
                  Navigator.pushNamed(context, '/admin');
                } else if (selectedRole == 'Instructor') {
                  Navigator.pushNamed(context, '/instructor');
                } else if (selectedRole == 'Student') {
                  Navigator.pushNamed(context, '/student');
                }
              },
              child: const Text('Login'),
            ),
          ],
        ),
      ),
    );
  }
}

// 3️⃣ Dashboards with Logout Buttons

class AdminDashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pop(context); // Go back to Login Screen
            },
          ),
        ],
      ),
      body: const Center(
        child: Text('Welcome, Admin!', style: TextStyle(fontSize: 24)),
      ),
    );
  }
}

class InstructorDashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Instructor Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pop(context); // Back to login
            },
          ),
        ],
      ),
      body: const Center(
        child: Text('Welcome, Instructor!', style: TextStyle(fontSize: 24)),
      ),
    );
  }
}

class StudentDashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
      body: const Center(
        child: Text('Welcome, Student!', style: TextStyle(fontSize: 24)),
      ),
    );
  }
}