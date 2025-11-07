import 'package:flutter/material.dart';

void main() {
  runApp(const ProfilDosenApp());
}

class ProfilDosenApp extends StatelessWidget {
  const ProfilDosenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profil Dosen App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blueAccent.shade100,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      home: const DaftarDosenPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class Dosen {
  final String nama;
  final String nip;
  final String keahlian;
  final String foto;
  final String email;

  const Dosen({
    required this.nama,
    required this.nip,
    required this.keahlian,
    required this.foto,
    required this.email,
  });
}

class DaftarDosenPage extends StatefulWidget {
  const DaftarDosenPage({super.key});

  @override
  State<DaftarDosenPage> createState() => _DaftarDosenPageState();
}

class _DaftarDosenPageState extends State<DaftarDosenPage> {
  final List<Dosen> daftarDosen = const [
    Dosen(
      nama: 'Lee Hee-seung, M.Mus',
      nip: '20020420 180 003',
      keahlian: 'Musik & Seni Pertunjukan',
      foto: 'assets/images/HEESEUNG.jpeg',
      email: 'heeseung.enha@univ.ac.id',
    ),
    Dosen(
      nama: 'Jay Park, M.Hum.',
      nip: '20020420 180 003',
      keahlian: 'Sejarah & Budaya Global',
      foto: 'assets/images/JAY.jpeg',
      email: 'jay.enha@univ.ac.id',
    ),
    Dosen(
      nama: 'Jake Sim, M.E.',
      nip: '20021115 176 004',
      keahlian: 'Ekonomi dan Keuangan',
      foto: 'assets/images/JAKE.jpeg',
      email: 'jake.enha@univ.ac.id',
    ),
    Dosen(
      nama: 'Park Sunghoon, M.Si.',
      nip: '20021208 181 005',
      keahlian: 'Komunikasi & Public Speaking',
      foto: 'assets/images/SUNGHOON.jpeg',
      email: 'sunghoon.enha@univ.ac.id',
    ),
    Dosen(
      nama: 'Kim Sunoo, M.Psi',
      nip: '20030624 177 006',
      keahlian: 'Psikologi & Konseling',
      foto: 'assets/images/SUNOO.jpeg',
      email: 'suno.enha@univ.ac.id',
    ),
    Dosen(
      nama: 'Yang Jungwon, M.Pd.',
      nip: '20040209 175 001',
      keahlian: 'Kepemimpinan & Manajemen',
      foto: 'assets/images/JUNGWON.jpeg',
      email: 'jungwon.enha@univ.ac.id',
    ),
    Dosen(
      nama: 'Nishimura Riki, M.Ds.',
      nip: '20051209 184 007',
      keahlian: 'Desain & Koreografi',
      foto: 'assets/images/NIKI.jpeg',
      email: 'niki.enha@univ.ac.id',
    ),
  ];

  List<Dosen> hasilPencarian = [];

  @override
  void initState() {
    super.initState();
    hasilPencarian = daftarDosen;
  }

  void _filterDosen(String query) {
    final hasil = daftarDosen.where((dosen) {
      final nama = dosen.nama.toLowerCase();
      final keahlian = dosen.keahlian.toLowerCase();
      final input = query.toLowerCase();
      return nama.contains(input) || keahlian.contains(input);
    }).toList();

    setState(() => hasilPencarian = hasil);
  }

  @override
  Widget build(BuildContext context) {
    final pinkSoft = Colors.blue.shade200;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Dosen'),
        backgroundColor: pinkSoft,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue.shade50, Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: TextField(
                onChanged: _filterDosen,
                decoration: InputDecoration(
                  hintText: 'Cari dosen berdasarkan nama atau keahlian...',
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: hasilPencarian.length,
                itemBuilder: (context, index) {
                  final dosen = hasilPencarian[index];
                  return Card(
                    color: Colors.blue.shade50,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 3,
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundImage: AssetImage(dosen.foto),
                        radius: 28,
                      ),
                      title: Text(
                        dosen.nama,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.blue.shade900,
                        ),
                      ),
                      subtitle: Text(
                        dosen.keahlian,
                        style: TextStyle(color: Colors.blue.shade400),
                      ),
                      trailing:
                          const Icon(Icons.arrow_forward_ios_rounded, size: 18),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => DetailDosenPage(dosen: dosen),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DetailDosenPage extends StatelessWidget {
  final Dosen dosen;

  const DetailDosenPage({super.key, required this.dosen});

  @override
  Widget build(BuildContext context) {
    final pinkSoft = Colors.blue.shade200;

    return Scaffold(
      appBar: AppBar(
        title: Text(dosen.nama),
        backgroundColor: pinkSoft,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.white, Colors.blue.shade50],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(
                  backgroundImage: AssetImage(dosen.foto),
                  radius: 70,
                ),
                const SizedBox(height: 20),
                Text(
                  dosen.nama,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue.shade900,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  dosen.keahlian,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.blue.shade400,
                  ),
                ),
                const Divider(height: 30, thickness: 1.2),
                _infoTile(Icons.badge, 'NIP', dosen.nip),
                _infoTile(Icons.email, 'Email', dosen.email),
                _infoTile(Icons.star, 'Bidang Keahlian', dosen.keahlian),
                const SizedBox(height: 30),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: pinkSoft,
                    foregroundColor: Colors.white,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Kembali'),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _infoTile(IconData icon, String label, String value) {
    return ListTile(
      leading: Icon(icon, color: Colors.blue.shade400),
      title: Text(label, style: TextStyle(color: Colors.blue.shade700)),
      subtitle: Text(value, style: TextStyle(color: Colors.grey.shade800)),
    );
  }
}