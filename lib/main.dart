import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class ToDo {
  String id;
  String title;
  bool isFinished;
  String date;

  ToDo({
    required this.id,
    required this.title,
    required this.isFinished,
    required this.date,
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const TodoPage(),
    );
  }
}

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  List<ToDo> todos = [];

  void _addTask() {
    setState(() {
      String uniqueId = DateTime.now().millisecondsSinceEpoch.toString();
      String formattedDate =
          "${DateTime.now().day}.${DateTime.now().month}.${DateTime.now().year}";

      ToDo newTodo = ToDo(
        id: uniqueId,
        title: "Задача №${todos.length + 1}",
        isFinished: false,
        date: formattedDate,
      );
      todos.add(newTodo);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Мои Задачи")),
      body: ListView.builder(
        itemCount: todos.length,
        itemBuilder: (context, index) {
          final item = todos[index];

          return ListTile(
            leading: Checkbox(
              value: item.isFinished,
              onChanged: (bool? value) {
                setState(() {
                  item.isFinished = value ?? false;
                });
                print(
                  "Задача изменена: ID: ${item.id}, Название: ${item.title}, Готово: ${item.isFinished}",
                );
              },
            ),
            title: Text(item.title),
            subtitle: Text("Дата создания: ${item.date}"),
            trailing: Icon(
              item.isFinished ? Icons.check_circle : Icons.circle_outlined,
              color: Colors.green,
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addTask,
        child: const Icon(Icons.add),
      ),
    );
  }
}
