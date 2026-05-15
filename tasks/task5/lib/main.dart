import 'package:flutter/material.dart';

void main() {
  runApp(const TaskApp());
}

class TaskApp extends StatelessWidget {
  const TaskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Flutter Task",
      theme: ThemeData(fontFamily: "Roboto"),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffECEFF1),

      appBar: AppBar(
        title: const Text("Modern UI Screen"),
        centerTitle: true,
        backgroundColor: Colors.teal,
        elevation: 0,
      ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.teal,
        onPressed: () {},
        child: const Icon(Icons.message),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
        child: Column(
          children: [
            const SizedBox(height: 40),

            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                "assets/images/1.jpg",
                height: 140,
                width: 140,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Discover Flutter Design",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),

            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 8,
                    offset: Offset(1, 4),
                  ),
                ],
              ),
              child: Column(
                children: const [
                  CustomField(
                    hintText: "Username",
                    iconData: Icons.person,
                    hidden: false,
                  ),

                  SizedBox(height: 15),

                  CustomField(
                    hintText: "Password",
                    iconData: Icons.lock_outline,
                    hidden: true,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 35),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text(
                  "Continue",
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CustomField extends StatelessWidget {
  final String hintText;
  final IconData iconData;
  final bool hidden;

  const CustomField({
    super.key,
    required this.hintText,
    required this.iconData,
    required this.hidden,
  });
  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: hidden,
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color(0xffF5F5F5),
        hintText: hintText,
        prefixIcon: Icon(iconData, color: Colors.teal),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
