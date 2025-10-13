import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Biodata Diri',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const BiodataPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class BiodataPage extends StatelessWidget {
  const BiodataPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Biodata Diri'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView( // biar bisa digulir kalau isinya banyak
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Foto profil
            CircleAvatar(
              radius: 70,
              backgroundColor: Colors.blue.shade100,
              backgroundImage: AssetImage('assets/images/profile.jpg'),
            ),
            const SizedBox(height: 20),

            // Nama dan deskripsi singkat
            const Text(
              'Soli Amalia Rahmadhani',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const Text(
              'Mahasiswa Sistem Informasi - UIN STS Jambi',
              style: TextStyle(fontSize: 16, color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),

            // Informasi kontak
            _buildInfoRow(Icons.email, 'soliamalia972@gmail.com'),
            const SizedBox(height: 10),
            _buildInfoRow(Icons.location_on, 'Jambi, Indonesia'),
            const SizedBox(height: 30),

            // Bagian tentang diri
            _buildSectionTitle('Tentang Saya'),
            const Text(
              'Mahasiswi semester 5 dengan ketertarikan pada bidang Desain Grafis. Berpengalaman dalam kegiatan sosial dan aktif berkontribusi dalam berbagai organisasi kampus.',
              style: TextStyle(fontSize: 14, color: Colors.black87),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),

            // Hobi
            _buildSectionTitle('Hobi'),
            Wrap(
              spacing: 12,
              runSpacing: 8,
              children: const [
                Chip(label: Text('Desain Grafis')),
                Chip(label: Text('Roblox')),
                Chip(label: Text('Menonton')),
              ],
            ),
            const SizedBox(height: 30),

            // Keahlian
            _buildSectionTitle('Keahlian'),
            _buildSkillBar('Canva', 0.95),
            _buildSkillBar('Photoshop', 0.5),
            const SizedBox(height: 30),

            // Tombol aksi
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Halo, Soli! Selamat datang 👋')),
                );
              },
              child: const Text('Tampilkan Pesan'),
            ),
          ],
        ),
      ),
    );
  }

  // Widget helper untuk membuat baris info
  static Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: Colors.blue),
        const SizedBox(width: 8),
        Text(text, style: const TextStyle(fontSize: 14)),
      ],
    );
  }

  // Widget helper untuk membuat judul bagian
  static Widget _buildSectionTitle(String title) {
    return Column(
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }

  // Widget helper untuk skill bar
  static Widget _buildSkillBar(String skill, double level) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(skill),
          const SizedBox(height: 4),
          LinearProgressIndicator(
            value: level,
            color: Colors.blue,
            backgroundColor: Colors.blue.shade100,
            minHeight: 6,
            borderRadius: BorderRadius.circular(10),
          ),
        ],
      ),
    );
  }
}