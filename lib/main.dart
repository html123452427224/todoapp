import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'To-Do List with Input Below',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: const TodoListPage(title: 'Moje To-Do'),
      debugShowCheckedModeBanner: false,
    );
  }
}

class TodoListPage extends StatefulWidget {
  const TodoListPage({super.key, required this.title});

  final String title;

  @override
  State<TodoListPage> createState() => _TodoListPageState();
}

class _TodoListPageState extends State<TodoListPage> {
  static const int maxItems = 10;

  List<String> todoItems = [];
  List<bool> todoDone = [];
  final TextEditingController todoController = TextEditingController();

  void _addTodoItem() {
    final text = todoController.text.trim();
    if (text.isEmpty) return;

    if (todoItems.length >= maxItems) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Maximální počet položek je 10')),
      );
      return;
    }

    setState(() {
      todoItems.add(text);
      todoDone.add(false);
      todoController.clear();
    });
  }

  void _removeTodoItem(int index) {
    setState(() {
      todoItems.removeAt(index);
      todoDone.removeAt(index);
    });
  }

  void _toggleDone(int index, bool? value) {
    setState(() {
      todoDone[index] = value ?? false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: theme.colorScheme.primary,
        elevation: 6,
        shadowColor: Colors.deepPurpleAccent.withOpacity(0.6),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Column(
          children: [
            // Seznam nahoře
            Expanded(
              child: todoItems.isEmpty
                  ? Center(
                      child: Text(
                        'Žádné položky',
                        style: theme.textTheme.bodyMedium
                            ?.copyWith(color: Colors.grey),
                      ),
                    )
                  : ListView.builder(
                      itemCount: todoItems.length,
                      itemBuilder: (context, index) {
                        return Card(
                          margin: const EdgeInsets.symmetric(
                              vertical: 6, horizontal: 0),
                          elevation: 3,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: ListTile(
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            // Tady jsme obalili text GestureDetector pro kliknutí
                            title: GestureDetector(
                              onTap: () {
                                _toggleDone(index, !todoDone[index]);
                              },
                              child: Text(
                                todoItems[index],
                                style: TextStyle(
                                  fontSize: 18,
                                  decoration: todoDone[index]
                                      ? TextDecoration.lineThrough
                                      : TextDecoration.none,
                                  color: todoDone[index]
                                      ? Colors.grey
                                      : Colors.black87,
                                ),
                              ),
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Checkbox(
                                  value: todoDone[index],
                                  onChanged: (value) =>
                                      _toggleDone(index, value),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(6)),
                                  activeColor: theme.colorScheme.primary,
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete,
                                      color: Colors.redAccent),
                                  onPressed: () => _removeTodoItem(index),
                                  tooltip: 'Smazat položku',
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
            const SizedBox(height: 12),
            // Input dole v Cardu
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15)),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: todoController,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText: 'Zadejte novou položku',
                        ),
                        onSubmitted: (_) => _addTodoItem(),
                      ),
                    ),
                    ElevatedButton(
                      onPressed: _addTodoItem,
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 14),
                        backgroundColor: theme.colorScheme.primary,
                        elevation: 5,
                      ),
                      child: const Text(
                        'Přidat',
                        style: TextStyle(fontSize: 16),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
