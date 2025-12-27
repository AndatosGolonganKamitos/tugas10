import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final user = FirebaseAuth.instance.currentUser;

  // Contoh data to-do (sementara masih lokal / belum ke database)
  List<Map<String, dynamic>> todos = [
    {"judul": "Belajar Flutter", "selesai": false},
    {"judul": "Mengerjakan Tugas Firebase", "selesai": false},
    {"judul": "Push ke GitHub", "selesai": true},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Beranda"),
        actions: [
          IconButton(
            onPressed: () => FirebaseAuth.instance.signOut(),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              "Selamat Datang, ${user?.email}!",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          
          // Daftar to-do
          Expanded(
            child: ListView.builder(
              itemCount: todos.length,
              itemBuilder: (context, index) {
                return CheckboxListTile(
                  title: Text(
                    todos[index]["judul"],
                    style: TextStyle(
                      decoration: todos[index]["selesai"]
                          ? TextDecoration.lineThrough  // coret jika selesai
                          : TextDecoration.none,
                    ),
                  ),
                  value: todos[index]["selesai"],
                  onChanged: (value) {
                    setState(() {
                      todos[index]["selesai"] = value!;
                    });
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
