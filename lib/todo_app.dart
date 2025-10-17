import 'package:flutter/material.dart';

void main() => runApp(ToDoApp());

class ToDoApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ToDo APP',
      theme: ThemeData(
        primarySwatch: Colors.purple,
        fontFamily: 'Roboto',
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.purple,
          foregroundColor: Colors.white,
          elevation: 3,
        ),
      ),
      home: ToDoHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ToDoHomePage extends StatefulWidget {
  @override
  _ToDoHomePageState createState() => _ToDoHomePageState();
}

class _ToDoHomePageState extends State<ToDoHomePage> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, dynamic>> _tasks = [];

  void _addTask() {
    final text = _controller.text.trim();
    if (text.isNotEmpty) {
      setState(() {
        _tasks.add({'text': text, 'completed': false});
        _controller.clear();
      });
       
      FocusScope.of(context).unfocus();
    }
  }

  void _toggleTask(int index) {
    setState(() {
      _tasks[index]['completed'] = !_tasks[index]['completed'];
    });
  }

  void _deleteTask(int index) {
    setState(() {
      _tasks.removeAt(index);
    });
  }

  void _clearAllTasks() {
    if (_tasks.isEmpty) return;
    
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Clear All Tasks'),
          content: Text('Are you sure you want to delete all tasks?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _tasks.clear();
                });
                Navigator.of(context).pop();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              child: Text('Clear All', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  void _refreshPage() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Refresh Page'),
          content: Text('Are you sure you want to refresh? This will clear all tasks.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _tasks.clear();
                  _controller.clear();
                });
                Navigator.of(context).pop();
                
                
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Page refreshed successfully!'),
                    backgroundColor: Colors.green,
                    duration: Duration(seconds: 2),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
              ),
              child: Text('Refresh', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('ToDo App'),
        centerTitle: true,
        actions: [
          
          IconButton(
            icon: Icon(Icons.refresh),
            onPressed: _refreshPage,
            tooltip: 'Refresh Page',
          ),
           
          if (_tasks.isNotEmpty)
            IconButton(
              icon: Icon(Icons.delete_sweep),
              onPressed: _clearAllTasks,
              tooltip: 'Clear All Tasks',
            ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.purple.shade50, Colors.white],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              
              Card(
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      TextField(
                        controller: _controller,
                        decoration: InputDecoration(
                          labelText: 'What needs to be done?',
                          labelStyle: TextStyle(color: Colors.purple),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.purple),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: Colors.purple, width: 2),
                          ),
                          suffixIcon: Icon(Icons.task, color: Colors.purple),
                        ),
                        onSubmitted: (_) => _addTask(),
                      ),
                      SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _addTask,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.purple,
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            'Add Task',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),

              // Tasks list
              Expanded(
                child: _tasks.isEmpty
                    ? _buildEmptyState()
                    : ListView.builder(
                        itemCount: _tasks.length,
                        itemBuilder: (context, index) {
                          final task = _tasks[index];
                          return _buildTaskItem(task, index);
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: _tasks.isNotEmpty
          ? Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                // Refresh FAB
                FloatingActionButton(
                  onPressed: _refreshPage,
                  backgroundColor: Colors.blue,
                  mini: true,
                  child: Icon(Icons.refresh, color: Colors.white),
                  tooltip: 'Refresh Page',
                ),
                SizedBox(height: 10),
                // Clear All FAB
                FloatingActionButton(
                  onPressed: _clearAllTasks,
                  backgroundColor: Colors.purple,
                  child: Icon(Icons.delete_sweep, color: Colors.white),
                  tooltip: 'Clear All Tasks',
                ),
              ],
            )
          : FloatingActionButton(
              onPressed: _refreshPage,
              backgroundColor: Colors.blue,
              child: Icon(Icons.refresh, color: Colors.white),
              tooltip: 'Refresh Page',
            ),
    );
  }

  Widget _buildTaskItem(Map<String, dynamic> task, int index) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      margin: EdgeInsets.symmetric(vertical: 4),
      child: Card(
        elevation: 2,
        color: task['completed'] ? Colors.green.shade50 : Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: ListTile(
          leading: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: task['completed'] ? Colors.green : Colors.purple.shade100,
              shape: BoxShape.circle,
            ),
            child: Icon(
              task['completed'] ? Icons.check : Icons.circle_outlined,
              color: task['completed'] ? Colors.white : Colors.purple,
              size: 20,
            ),
          ),
          title: Text(
            task['text'],
            style: TextStyle(
              fontSize: 16,
              decoration: task['completed'] ? TextDecoration.lineThrough : TextDecoration.none,
              color: task['completed'] ? Colors.grey.shade600 : Colors.black87,
              fontWeight: task['completed'] ? FontWeight.normal : FontWeight.w500,
            ),
          ),
          trailing: IconButton(
            icon: Icon(Icons.delete_outline, color: Colors.red.shade400),
            onPressed: () => _deleteTask(index),
            tooltip: 'Delete Task',
          ),
          onTap: () => _toggleTask(index),
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.task_alt, size: 80, color: Colors.grey.shade300),
          SizedBox(height: 16),
          Text(
            'No tasks yet!',
            style: TextStyle(fontSize: 20, color: Colors.grey.shade600),
          ),
          SizedBox(height: 8),
          Text(
            'Add a task to get started',
            style: TextStyle(color: Colors.grey.shade500),
          ),
          SizedBox(height: 20),
          ElevatedButton.icon(
            onPressed: _refreshPage,
            icon: Icon(Icons.refresh),
            label: Text('Refresh Page'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}