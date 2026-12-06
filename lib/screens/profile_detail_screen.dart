import 'package:flutter/material.dart';

class ProfileDetailScreen extends StatelessWidget {
  const ProfileDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, Object>> biodataList = [
      {
        'icon': Icons.badge,
        'title': 'Nama Lengkap',
        'subtitle': 'MARZHANDA EKA DYANITA',
      },
      {
        'icon': Icons.numbers,
        'title': 'Nomor Induk Mahasiswa (NIM)',
        'subtitle': '1482300089',
      },
      {
        'icon': Icons.school,
        'title': 'Program Studi',
        'subtitle': 'Sistem Informasi / Pengembangan Aplikasi Bergerak',
      },
      {
        'icon': Icons.email,
        'title': 'Email Akademik',
        'subtitle': 'marzhanda.1482300089@student.ac.id',
      },
      {
        'icon': Icons.location_on,
        'title': 'Domisili',
        'subtitle': 'Lamongan, Jawa Timur',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Biodata'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Hero Animation untuk Foto Profil
            Hero(
              tag: 'profile-hero',
              child: ClipOval(
                child: Image.asset(
                  'assets/images/profile.jpg',
                  width: 140,
                  height: 140,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return CircleAvatar(
                      radius: 70,
                      backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                      child: const Icon(Icons.person, size: 70),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'MARZHANDA EKA DYANITA',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const Text(
              'NIM: 1482300089',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 24),

            // ListView untuk rincian biodata
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: biodataList.length,
              itemBuilder: (context, index) {
                final item = biodataList[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    leading: Icon(
                      item['icon'] as IconData,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    title: Text(
                      item['title'] as String,
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    subtitle: Text(
                      item['subtitle'] as String,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 20),

            // Button Widget untuk kembali
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Kembali ke Beranda'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}