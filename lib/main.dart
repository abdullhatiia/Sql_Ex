import 'dart:math';

import 'package:flutter/material.dart';
import 'package:sql_ex/db_helper.dart';
import 'package:sql_ex/task_model.dart';

void main() async {
  DBHelper dbHelper = DBHelper();
  TaskModel taskModel1 = TaskModel(
    title: "task1",
    isCompleted: false,
    date: "2023-08-20",
  );
  TaskModel taskModel2 = TaskModel(
    title: "task1",
    isCompleted: false,
    date: "2023-08-20",
  );
  TaskModel taskModel3 = TaskModel(
    title: "task1",
    isCompleted: false,
    date: "2023-08-20",
  );
  dbHelper.insertTask(taskModel1);
  dbHelper.insertTask(taskModel2);
  dbHelper.insertTask(taskModel3);

  List<TaskModel> tasks = await dbHelper.getTaskes();
  tasks.forEach((oneTask) {
    log(oneTask.toMap().toString() as num);
  });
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
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
