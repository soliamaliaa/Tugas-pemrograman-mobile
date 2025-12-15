import 'package:flutter/material.dart';
import '../models/todo.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class TodoListPage extends StatefulWidget {
  @override
  _TodoListPageState createState() => _TodoListPageState();
}

class _TodoListPageState extends State<TodoListPage> {
  List<Todo> todos = [];

  @override
  void initState() {
    super.initState();
    _loadTodos();
  }

  // --------------------------------------
  // CREATE
  // --------------------------------------
  void _addTodo(String title) {
    setState(() {
      todos.add(Todo(
        id: DateTime.now().toString(),
        title: title,
        createdAt: DateTime.now(),
      ));
    });
    _saveTodos();
  }

  // --------------------------------------
  // UPDATE
  // --------------------------------------
  void _editTodo(int index, String newTitle) {
    setState(() {
      todos[index].title = newTitle;
    });
    _saveTodos();
  }

  // --------------------------------------
  // DELETE
  // --------------------------------------
  void _deleteTodo(int index) {
    setState(() {
      todos.removeAt(index);
    });
    _saveTodos();
  }

  // --------------------------------------
  // SAVE DATA
  // --------------------------------------
  Future<void> _saveTodos() async {
    final prefs = await SharedPreferences.getInstance();

    List<Map<String, dynamic>> jsonList =
        todos.map((todo) => todo.toJson()).toList();

    await prefs.setString('todos', jsonEncode(jsonList));
  }

  // --------------------------------------
  // LOAD DATA
  // --------------------------------------
  Future<void> _loadTodos() async {
    final prefs = await SharedPreferences.getInstance();

    String? jsonString = prefs.getString('todos');

    if (jsonString != null) {
      List<dynamic> jsonData = jsonDecode(jsonString);

      setState(() {
        todos = jsonData.map((item) => Todo.fromJson(item)).toList();
      });
    }
  }

  // --------------------------------------
  // ADD DIALOG
  // --------------------------------------
  void _showAddDialog() {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Tambah Todo"),
          content: TextField(
            controller: controller,
            decoration: InputDecoration(labelText: "Judul todo"),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Batal"),
            ),
            ElevatedButton(
              onPressed: () {
                if (controller.text.isNotEmpty) {
                  _addTodo(controller.text);
                }
                Navigator.pop(context);
              },
              child: Text("Tambah"),
            ),
          ],
        );
      },
    );
  }

  // --------------------------------------
  // EDIT DIALOG
  // --------------------------------------
  void _showEditDialog(int index) {
    final controller = TextEditingController(text: todos[index].title);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Edit Todo"),
          content: TextField(
            controller: controller,
            decoration: InputDecoration(labelText: "Edit judul"),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Batal"),
            ),
            ElevatedButton(
              onPressed: () {
                if (controller.text.isNotEmpty) {
                  _editTodo(index, controller.text);
                }
                Navigator.pop(context);
              },
              child: Text("Simpan"),
            ),
          ],
        );
      },
    );
  }

  // --------------------------------------
  // UI MAIN
  // --------------------------------------
  // --------------------------------------
// UI MAIN
// --------------------------------------
@override
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: Color(0xffF3F4F6),

    appBar: AppBar(
      backgroundColor: Colors.blue,   // 🔵 Warna biru
      title: Text(
        "Todo List",
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 20,
          color: Colors.white,
        ),
      ),
      elevation: 0,
      centerTitle: true,
    ),

body: todos.isEmpty
    ? Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(Icons.assignment_outlined,
                size: 90, color: Colors.grey.shade400),
            SizedBox(height: 12),
            Text(
              "Belum ada todo",
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
      )

        : ListView.builder(
            padding: EdgeInsets.all(16),
            itemCount: todos.length,
            itemBuilder: (context, index) {
              final todo = todos[index];

              return Container(
                margin: EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: ListTile(
                  leading: Checkbox(
                    activeColor: Colors.blue,  // 🔵 Checkbox warna biru
                    value: todo.isCompleted,
                    onChanged: (value) {
                      setState(() {
                        todo.isCompleted = value!;
                      });
                      _saveTodos();
                    },
                  ),
                  title: Text(
                    todo.title,
                    style: TextStyle(
                      fontSize: 16,
                      color: todo.isCompleted ? Colors.grey : Colors.black,
                      decoration: todo.isCompleted
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),
                  subtitle: Text(
                    "${todo.createdAt.day}/${todo.createdAt.month}/${todo.createdAt.year}",
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade600,
                    ),
                  ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                     icon: Icon(Icons.edit, color: Colors.blue),
                    onPressed: () => _showEditDialog(index),
                ),
                IconButton(
                   icon: Icon(Icons.delete, color: Colors.red),
                  onPressed: () => _deleteTodo(index),
                ),
              ],
            ),
                  onTap: () => _showEditDialog(index),
                ),
              );
            },
          ),

    floatingActionButton: FloatingActionButton(
      backgroundColor: Colors.blue, // 🔵 FAB warna biru
      child: Icon(Icons.add, size: 28),
      onPressed: _showAddDialog,
    ),
  );
}
}