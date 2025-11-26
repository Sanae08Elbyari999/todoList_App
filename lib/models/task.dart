import 'package:flutter/material.dart';
import 'package:todolist_app/models/task.dart';  // ← Importer le modèle

class Tasks extends StatefulWidget {
  const Tasks({super.key});

  @override
  State<Tasks> createState() {
    return _TasksState();
  }
}

class _TasksState extends State<Tasks> {
  // Liste statique de tâches
  final List<Task> _registeredTasks = [
    Task(
      title: 'Apprendre Flutter',
      description: 'Suivre le cours pour apprendre de nouvelles compétences',
      date: DateTime.now(),
      category: Category.work,
    ),
    Task(
      title: 'Faire les courses',
      description: 'Acheter des provisions pour la semaine',
      date: DateTime.now().subtract(const Duration(days: 1)),
      category: Category.shopping,
    ),
    Task(
      title: 'Rediger un CR',
      description: '',
      date: DateTime.now().subtract(const Duration(days: 2)),
      category: Category.personal,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter ToDoList'),
        actions: [
          IconButton(
            onPressed: _openAddTaskOverlay,  // ← Plus de {}, référence directe
            icon: const Icon(Icons.add),
            ),
        ],
      ),
      body: Column(
        children: const [
          Text('The title'),
          Text('Tasks list...'),
        ],
      ),
    );
  }
  void _openAddTaskOverlay() {
  showModalBottomSheet(
    context: context,
    builder: (ctx) => const NewTask(),  // ← Utilise notre nouveau widget
  );
}
}