// lib/activity_detail_page.dart
import 'package:flutter/material.dart';
import 'models/activity_model.dart';

class ActivityDetailPage extends StatefulWidget {
  final Activity activity;
  final int index;

  const ActivityDetailPage({
    super.key,
    required this.activity,
    required this.index,
  });

  @override
  State<ActivityDetailPage> createState() => _ActivityDetailPageState();
}

class _ActivityDetailPageState extends State<ActivityDetailPage> {
  late Activity _activity;

  @override
  void initState() {
    super.initState();
    _activity = widget.activity;
  }

  Future<void> _confirmDelete() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Konfirmasi Hapus'),
        content: const Text('Yakin ingin menghapus aktivitas ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text(
              'Hapus',
              style: TextStyle(color: Colors.redAccent),
            ),
          ),
        ],
      ),
    );

    if (!mounted) return;

    if (confirm == true) {
      Navigator.pop(context, {'action': 'delete', 'index': widget.index});
    }
  }

  @override
  Widget build(BuildContext context) {
    final blue = Colors.blue.shade600;
    final blueLight = Colors.blue.shade50;

    return Scaffold(
      backgroundColor: blueLight,
      appBar: AppBar(
        title: const Text('Detail Aktivitas'),
        backgroundColor: blue,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 2,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 5,
          color: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _activity.name,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: blue,
                      ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Chip(
                      label: Text(
                        _activity.category,
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                      backgroundColor: Colors.blue.shade100,
                      side: BorderSide(color: Colors.blue.shade100),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      '${_activity.duration} jam',
                      style: const TextStyle(fontSize: 14),
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        Icon(
                          _activity.isDone
                              ? Icons.check_circle
                              : Icons.hourglass_bottom,
                          color: _activity.isDone ? Colors.green : Colors.orange,
                          size: 20,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          _activity.isDone ? 'Selesai' : 'Belum',
                          style: const TextStyle(fontSize: 14),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Text(
                  'Catatan tambahan:',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _activity.note?.isNotEmpty == true ? _activity.note! : '-',
                  style: const TextStyle(fontSize: 14),
                ),
                const Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        side: BorderSide(color: blue),
                      ),
                      child: Text(
                        'Kembali',
                        style: TextStyle(color: blue),
                      ),
                    ),
                    ElevatedButton.icon(
                      onPressed: _confirmDelete,
                      icon: const Icon(Icons.delete, size: 18),
                      label: const Text('Hapus Aktivitas'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.redAccent,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 2,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
