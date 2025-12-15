// add_activity_page.dart
import 'package:flutter/material.dart';
import 'models/activity_model.dart';

class AddActivityPage extends StatefulWidget {
  const AddActivityPage({super.key});

  @override
  State<AddActivityPage> createState() => _AddActivityPageState();
}

class _AddActivityPageState extends State<AddActivityPage> {
  final _nameController = TextEditingController();
  final _noteController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  String _category = 'Belajar';
  double _duration = 1; // slider (1-8)
  bool _isDone = false;

  void _save() {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Kesalahan'),
          content: const Text('Nama aktivitas wajib diisi.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );
      return;
    }

    final newActivity = Activity(
      name: name,
      category: _category,
      duration: _duration.round(),
      isDone: _isDone,
      note: _noteController.text.trim().isEmpty ? null : _noteController.text.trim(),
    );

    if (!mounted) return; // ✅ mencegah error BuildContext setelah async
    Navigator.pop(context, newActivity);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Aktivitas Baru'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Nama Aktivitas
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Nama Aktivitas *',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),

              // Kategori
              DropdownButtonFormField<String>(
                initialValue: _category, // ✅ pakai initialValue
                items: const [
                  DropdownMenuItem(value: 'Belajar', child: Text('Belajar')),
                  DropdownMenuItem(value: 'Ibadah', child: Text('Ibadah')),
                  DropdownMenuItem(value: 'Olahraga', child: Text('Olahraga')),
                  DropdownMenuItem(value: 'Hiburan', child: Text('Hiburan')),
                  DropdownMenuItem(value: 'Lainnya', child: Text('Lainnya')),
                ],
                onChanged: (v) {
                  if (v != null) setState(() => _category = v);
                },
                decoration: const InputDecoration(
                  labelText: 'Kategori',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),

              // Durasi
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Durasi (Jam): ${_duration.round()}'),
                  Slider(
                    value: _duration,
                    min: 1,
                    max: 8,
                    divisions: 7,
                    label: '${_duration.round()}',
                    onChanged: (v) => setState(() => _duration = v),
                  ),
                ],
              ),

              // Status
              SwitchListTile(
                title: const Text('Sudah Selesai'),
                subtitle: Text(_isDone ? 'Selesai' : 'Belum selesai'),
                value: _isDone,
                onChanged: (v) => setState(() => _isDone = v),
              ),
              const SizedBox(height: 12),

              // Catatan
              TextFormField(
                controller: _noteController,
                decoration: const InputDecoration(
                  labelText: 'Catatan Tambahan (opsional)',
                  border: OutlineInputBorder(),
                ),
                maxLines: 4,
              ),

              const SizedBox(height: 18),

              // Tombol Simpan
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _save,
                      child: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 14),
                        child: Text('Simpan'),
                      ),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
