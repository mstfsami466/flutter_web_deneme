// ignore_for_file: unused_field

import 'package:flutter/material.dart';
import 'package:flutter_web_deneme/pages/settings_page/settings_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;
  /// Arama & filtre state (UI için duruyor)
  String _searchQuery = '';
  String? _priorityFilter;
  String? _dueFilter;

  /// Demo Görev verileri.
  final List<Map<String, dynamic>> _tasks = [
    {
      'title': 'Complete project report',
      'priority': 'High',
      'due': 'Yesterday',
      'completed': false,
    },
    {
      'title': 'Plan team meeting',
      'priority': 'Medium',
      'due': 'Monday',
      'completed': false,
    },
    {
      'title': 'Review code changes',
      'priority': 'Low',
      'due': 'Today',
      'completed': false,
    },
    {
      'title': 'Prepare presentation',
      'priority': 'High',
      'due': 'Tomorrow',
      'completed': false,
    },
    {
      'title': 'Update documentation',
      'priority': 'Medium',
      'due': 'Friday',
      'completed': false,
    },
  ];

  //Hızlı görev ekleme fonksiyonu. Fena değil aklıma bu geldi
  Future<void> _addTask() async {
    setState(() {
      _tasks.add({
        'title': 'New Task',
        'priority': 'Low',
        'due': 'Next Week',
        'completed': false,
      });
    });

    /// Burda Snackbar ile kullanıcıya bildirim gönderiyorusz dayı kısa süreli.
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Task Added!'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  /// Görev öncelik renkleri
  Color _priorityColor(String? p) {
    switch (p) {
      case 'High':
        return Colors.red;
      case 'Medium':
        return Colors.orange;
      default:
        return Colors.green;
    }
  }

  /// sayfa üstü toolbar başlık, arama, görev ekleme ve filtreler
  Widget _buildToolbar() {
    final border = OutlineInputBorder(borderRadius: BorderRadius.circular(10));
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.black12, width: 0.5)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Sol: sayfa başlığı
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'All Tasks',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(
                  'Manage, your tasks efficiently',
                  style: TextStyle(fontSize: 14, color: Colors.black54),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 260,
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search task...',
                        prefixIcon: const Icon(Icons.search),
                        isDense: true,
                        filled: true,
                        fillColor: Colors.white,
                        border: border,
                        enabledBorder: border,
                        focusedBorder: border,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 12,
                        ),
                      ),
                      onChanged: (val) => setState(() => _searchQuery = val),
                    ),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton.icon(
                    onPressed: _addTask,
                    icon: const Icon(Icons.add),
                    label: const Text('Add Task'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      elevation: 2,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 160,
                    child: DropdownButtonFormField<String>(
                      value: _priorityFilter,
                      isDense: true,
                      decoration: InputDecoration(
                        hintText: 'Priority',
                        prefixIcon: const Icon(Icons.flag),
                        filled: true,
                        fillColor: Colors.white,
                        border: border,
                        enabledBorder: border,
                        focusedBorder: border,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 12,
                        ),
                      ),
                      items: const [
                        DropdownMenuItem(value: 'High', child: Text('High')),
                        DropdownMenuItem(
                          value: 'Medium',
                          child: Text('Medium'),
                        ),
                        DropdownMenuItem(value: 'Low', child: Text('Low')),
                      ],
                      onChanged: (val) => setState(() => _priorityFilter = val),
                    ),
                  ),
                  const SizedBox(width: 12),
                  SizedBox(
                    width: 180,
                    child: DropdownButtonFormField<String>(
                      value: _dueFilter,
                      isDense: true,
                      decoration: InputDecoration(
                        hintText: 'Due',
                        prefixIcon: const Icon(Icons.event),
                        filled: true,
                        fillColor: Colors.white,
                        border: border,
                        enabledBorder: border,
                        focusedBorder: border,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 12,
                        ),
                      ),
                      items: const [
                        DropdownMenuItem(
                          value: 'Yesterday',
                          child: Text('Yesterday'),
                        ),
                        DropdownMenuItem(value: 'Today', child: Text('Today')),
                        DropdownMenuItem(
                          value: 'Tomorrow',
                          child: Text('Tomorrow'),
                        ),
                        DropdownMenuItem(
                          value: 'Monday',
                          child: Text('Monday'),
                        ),
                        DropdownMenuItem(
                          value: 'Friday',
                          child: Text('Friday'),
                        ),
                        DropdownMenuItem(
                          value: 'Next Week',
                          child: Text('Next Week'),
                        ),
                      ],
                      onChanged: (val) => setState(() => _dueFilter = val),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// seçilen sekmeye göre sayfa gövdesini döndürür.
  Widget _getBodyContent() {
    switch (_selectedIndex) {
      case 0:
      case 1:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildToolbar(),
            Expanded(
              child: Align(
                alignment: Alignment.topCenter,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 720),
                  child: _buildTaskList(_tasks),
                ),
              ),
            ),
          ],
        );
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildTaskList(List<Map<String, dynamic>> list) {
    if (list.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24.0),
          child: Text('Görev bulunamadı', style: TextStyle(fontSize: 16)),
        ),
      );
    }
    return ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: list.length,
      itemBuilder: (context, index) {
        final task = list[index];
        final completed = task['completed'] as bool? ?? false;
        final priority = task['priority'] as String?;
        final color = _priorityColor(priority);
        return Card(
          margin: const EdgeInsets.only(bottom: 16.0),
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListTile(
            leading: Checkbox(
              value: completed,
              onChanged:
                  (value) => setState(() => task['completed'] = value ?? false),
            ),
            title: Text(
              task['title'] as String,
              style: TextStyle(
                decoration:
                    completed
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
              ),
            ),
            subtitle: Text('Due: ${task['due']}'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: color.withOpacity(0.35)),
                  ),
                  child: Text(
                    priority ?? '-',
                    style: TextStyle(color: color, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.edit, color: Colors.blue),
                  onPressed: () => debugPrint('Edit task: ${task['title']}'),
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () => setState(() => _tasks.remove(task)),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Container(
            width: 250,
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(right: BorderSide(color: Colors.grey, width: 0.5)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: const [
                      Icon(Icons.check_circle, color: Colors.blue, size: 32),
                      SizedBox(width: 8),
                      Text(
                        'TaskFlow',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                // Navigasyon
                ListTile(
                  leading: const Icon(Icons.list),
                  title: const Text('All Tasks'),
                  selected: _selectedIndex == 0,
                  selectedTileColor: Colors.blueAccent.withOpacity(0.1),
                  onTap: () => setState(() => _selectedIndex = 0),
                ),
                ListTile(
                  leading: const Icon(Icons.check),
                  title: const Text('Completed'),
                  selected: _selectedIndex == 1,
                  selectedTileColor: Colors.blueAccent.withOpacity(0.1),
                  onTap: () => setState(() => _selectedIndex = 1),
                ),
                ListTile(
                  leading: const Icon(Icons.settings),
                  title: const Text('Settings'),
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SettingsPage(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          Expanded(child: _getBodyContent()),
        ],
      ),
    );
  }
}
