import 'dart:math';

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
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final textEditingController = TextEditingController();
  final textEditingController2 = TextEditingController();
  final textEditingController3 = TextEditingController();
  int res = 0;

  output() {
    final n = int.parse(textEditingController.text.trim().split(' ').first);
    final m = int.parse(textEditingController.text.trim().split(' ').last);

    final ai = textEditingController2.text
        .trim()
        .split(' ')
        .map((e) => int.parse(e))
        .toList();

    final bi = textEditingController3.text
        .trim()
        .split(' ')
        .map((e) => int.parse(e))
        .toList();

    for (var i = 0; i < n; i++) {
      for (var a in ai) {
        if (m >= a) {
          res = bi.reduce((value, element) => value + element) + m;
        } else {
          res = m;
        }
        setState(() {});
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              TextField(controller: textEditingController),
              TextField(controller: textEditingController2),
              TextField(controller: textEditingController3),
              ElevatedButton(onPressed: output, child: Text('cek')),
              Text(res.toString()),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
