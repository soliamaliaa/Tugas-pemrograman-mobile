// home_page.dart
import 'package:flutter/material.dart';
import 'models/activity_model.dart';
import 'add_activity_page.dart';
import 'activity_detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Activity> activities = [];

  void _openAddActivity() async {
    final result = await Navigator.push<Activity>(
      context,
      MaterialPageRoute(builder: (_) => const AddActivityPage()),
    );

    if (!mounted) return; 

    if (result != null) {
      setState(() {
        activities.add(result);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Aktivitas "${result.name}" ditambahkan')),
      );
    }
  }

  void _openDetail(int index) async {
    final result = await Navigator.push<Map<String, dynamic>?>(
      context,
      MaterialPageRoute(
        builder: (_) => ActivityDetailPage(activity: activities[index], index: index),
      ),
    );

    if (!mounted) return; 

    if (result != null) {
      if (result['action'] == 'delete') {
        setState(() {
          activities.removeAt(index);
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Aktivitas dihapus')),
        );
      } else if (result['action'] == 'update' && result['activity'] is Activity) {
        setState(() {
          activities[index] = result['activity'] as Activity;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Activity Tracker'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: _openAddActivity,
            icon: const Icon(Icons.add),
            tooltip: 'Tambah Aktivitas Baru',
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: activities.isEmpty
            ? Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Belum ada aktivitas.'),
                    const SizedBox(height: 8),
                    ElevatedButton.icon(
                      onPressed: _openAddActivity,
                      icon: const Icon(Icons.add),
                      label: const Text('Tambah Aktivitas Baru'),
                    )
                  ],
                ),
              )
            : ListView.builder(
                itemCount: activities.length,
                itemBuilder: (context, index) {
                  final a = activities[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    child: ListTile(
                      onTap: () => _openDetail(index),
                      title: Text(a.name),
                      subtitle: Text('${a.category} • ${a.duration} jam'),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(a.isDone ? Icons.check_circle : Icons.radio_button_unchecked,
                              color: a.isDone ? Colors.green : Colors.grey),
                          const SizedBox(height: 4),
                          Text(a.isDone ? 'Selesai' : 'Belum', style: const TextStyle(fontSize: 12)),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddActivity,
        child: const Icon(Icons.add),
        tooltip: 'Tambah Aktivitas',
      ),
    );
  }
}
