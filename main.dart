import 'package:flutter/material.dart';

void main() {
  runApp(SidAI());
}

class SidAI extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SidHome(),
    );
  }
}

class SidHome extends StatefulWidget {
  @override
  _SidHomeState createState() => _SidHomeState();
}

class _SidHomeState extends State<SidHome> {
  String response = "Hello! Main Sid hoon, aapka AI Assistant.";

  void askSid(String query) {
    setState(() {
      if (query.toLowerCase().contains("hello") ||
          query.toLowerCase().contains("hi")) {
        response = "Namaste! Main Sid hoon. Kaise ho?";
      } else if (query.toLowerCase().contains("stock")) {
        response = "Main stock market ka basic analysis kar sakta hoon.";
      } else if (query.toLowerCase().contains("report")) {
        response = "Main aapke mobile ki report banane ka kaam karunga.";
      } else {
        response = "Mujhe samajh nahi aaya, lekin main seekh raha hoon.";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    TextEditingController controller = TextEditingController();
    return Scaffold(
      appBar: AppBar(
        title: Text("Sid AI"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              response,
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 20),
            TextField(
              controller: controller,
              decoration: InputDecoration(
                labelText: "Sid se poochho...",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                askSid(controller.text);
              },
              child: Text("Poochho"),
            )
          ],
        ),
      ),
    );
  }
}
