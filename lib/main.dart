import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UI Components',
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue)),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CarouselView & GridView')),
      body: Column(
        children: [
          SizedBox(
            height: 200,
            child: CarouselView(
              itemExtent: 300,
              children: List.generate(10, (i) => Container(
                color: Colors.primaries[i % Colors.primaries.length],
                child: Center(child: Text('Item ${i + 1}', style: const TextStyle(fontSize: 24, color: Colors.white))),
              )),
            ),
          ),
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              children: List.generate(12, (i) => Card(
                child: Center(child: Text('Object ${i + 1}')),
              )),
            ),
          ),
        ],
      ),
    );
  }
}
