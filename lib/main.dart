import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Alaiy 🌊"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          // You can adjust this width breakpoint (e.g. 800)
          bool isWide = constraints.maxWidth > 800;

          // Center the column if the screen is wide
          Widget content = Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Prady's Thoughts", style: TextStyle(fontSize: 24)),
                const SizedBox(height: 15.0),
                Expanded(
                  child: ListView(
                    children: [
                      Text(
                        "Prady thinks Alaiy should not have a leave policy coz everyone is free to take any amount of leaves they want\n\n" * 30,
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );

          if (isWide) {
            // For web or desktop screens — center the content in a narrower column
            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 600),
                child: content,
              ),
            );
          } else {
            // For mobile — just show normally
            return content;
          }
        },
      ),
    );
  }
}
