import 'package:flutter/material.dart';

void main() {
  runApp(const ProfileApp());
}

class ProfileApp extends StatelessWidget {
  const ProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile App',
      debugShowCheckedModeBanner: false,
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final TextEditingController _usernameController = TextEditingController();
  String _username = "Jaffar Raza Kazmi";
  String _validationMessage = "";

  void _updateUsername() {
    setState(() {
      if (_usernameController.text.isEmpty) {
        _validationMessage = "Username cannot be empty!";
      } else {
        _username = _usernameController.text.trim();
        _validationMessage = "Username updated successfully!";
        _usernameController.clear();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Check the screen orientation
    var orientation = MediaQuery.of(context).orientation == Orientation.portrait
        ? "Portrait"
        : "Landscape";

    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile Screen", style: TextStyle(
          color: Colors.white,
        ),),
        backgroundColor: Colors.teal,

      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Profile Picture
              const CircleAvatar(
                radius: 90,
                backgroundImage: AssetImage('assets/profile.png'),
              ),
              const SizedBox(height: 16),

              // Name and Email
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: TextStyle(color: Colors.teal),
                  children: [
                    TextSpan(
                      text: "$_username\n",
                      style:
                      TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
                    ),
                    TextSpan(
                      text: "57375@students.riphah.edu.pk",
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Row with Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text("Edit button clicked")),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                    ),
                    child: const Text("Edit", style: TextStyle(
                      color: Colors.white,
                    ),),
                  ),
                  const SizedBox(width: 16),
                  TextButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Logout clicked")),
                      );
                    },
                    child: const Text("Logout", style: TextStyle(
                      color: Colors.teal,
                    ),),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Container with description
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.teal.shade50,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  "I am a Computer Science student passionate about AI/ML and web development using the MERN stack.",
                  style: TextStyle(fontSize: 16),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 20),

              // TextField for username input
              TextField(
                controller: _usernameController,
                decoration: InputDecoration(
                  labelText: "Enter username",
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.check),
                    onPressed: _updateUsername,
                  ),
                ),
              ),
              const SizedBox(height: 10),

              // Validation message
              Text(
                _validationMessage,
                style: TextStyle(
                  color: _validationMessage.contains("cannot")
                      ? Colors.red
                      : Colors.green,
                ),
              ),

              const SizedBox(height: 30),

              // Orientation display
              Text(
                "Current Orientation: $orientation",
                style: const TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.blueGrey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
