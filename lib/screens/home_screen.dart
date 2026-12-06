import 'package:flutter/material.dart';

import '../model/project_model.dart';
import '../routes/app_routes.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onToggleTheme;
  final bool isDarkMode;

  const HomeScreen({
    super.key,
    required this.onToggleTheme,
    required this.isDarkMode,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedCategory = 'Semua';
  int _likeCount = 24;
  bool _isLiked = false;

  final List<Map<String, String>> _experiences = [
    {
      'title': 'S1 Sistem dan Teknologi Informasi',
      'subtitle': 'Mahasiswa Aktif — NIM 1482300089',
      'year': '2023 - Sekarang',
    },
    {
      'title': 'Praktikum Pengembangan Aplikasi Bergerak',
      'subtitle': 'Flutter, Dart, UI/UX & State Management',
      'year': '2026',
    },
    {
      'title': 'Anggota Himpunan Mahasiswa HIMASISTA',
      'subtitle': 'Divisi Riset dan Teknologi Informasi',
      'year': '2024 - 2025',
    },
  ];

  final List<ProjectModel> _allProjects = [
    ProjectModel(
      id: 'p1',
      title: 'Aplikasi Kasir UMKM',
      category: 'Mobile',
      description: 'Aplikasi pencatatan transaksi harian, manajemen stok barang, dan laporan laba rugi otomatis berbasis Flutter.',
      imageUrl: 'https://picsum.photos/seed/kasir/600/400',
      techStack: ['Flutter', 'Dart', 'SQLite'],
    ),
    ProjectModel(
      id: 'p2',
      title: 'Desain UI Smart Campus',
      category: 'UI/UX',
      description: 'Prototipe antarmuka aplikasi akademik mahasiswa untuk absensi QR code, jadwal kuliah, dan kartu ujian digital.',
      imageUrl: 'https://picsum.photos/seed/campus/600/400',
      techStack: ['Figma', 'Material 3', 'Prototyping'],
    ),
    ProjectModel(
      id: 'p3',
      title: 'Web Portal Event Kampus',
      category: 'Web',
      description: 'Sistem informasi pendaftaran seminar nasional dengan verifikasi tiket otomatis dan dasbor panitia.',
      imageUrl: 'https://picsum.photos/seed/event/600/400',
      techStack: ['HTML/CSS', 'JavaScript', 'REST API'],
    ),
    ProjectModel(
      id: 'p4',
      title: 'Tracker Kebiasaan Sehat',
      category: 'Mobile',
      description: 'Aplikasi pengingat minum air harian dan target olahraga dengan grafik progres mingguan.',
      imageUrl: 'https://picsum.photos/seed/health/600/400',
      techStack: ['Flutter', 'Local Notification'],
    ),
  ];

  List<ProjectModel> get _filteredProjects {
    if (_selectedCategory == 'Semua') return _allProjects;
    return _allProjects
        .where((project) => project.category == _selectedCategory)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final categories = ['Semua', 'Mobile', 'UI/UX', 'Web'];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Portofolio Saya',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          // IconButton untuk fitur kreatifitas Dark/Light Mode
          IconButton(
            tooltip: 'Ganti Tema',
            onPressed: widget.onToggleTheme,
            icon: Icon(widget.isDarkMode ? Icons.light_mode : Icons.dark_mode),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
// --- KARTU PROFIL UTAMA ---
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  colors: [
                    Theme.of(context).colorScheme.primaryContainer,
                    Theme.of(context).colorScheme.surfaceContainerLow,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  Row(
                    children: [
                      // Hero + Image Local dengan Bingkai
                      Hero(
                        tag: 'profile-hero',
                        child: Container(
                          padding: const EdgeInsets.all(3),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Theme.of(context).colorScheme.primary,
                              width: 2,
                            ),
                          ),
                          child: ClipOval(
                            child: Image.asset(
                              'assets/images/profile.jpg',
                              width: 72,
                              height: 72,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'MARZHANDA EKA DYANITA',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: Theme.of(context)
                                    .colorScheme
                                    .primary
                                    .withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.badge,
                                    size: 14,
                                    color:
                                        Theme.of(context).colorScheme.primary,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    'NIM: 1482300089',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color:
                                          Theme.of(context).colorScheme.primary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              'Mobile & UI/UX Enthusiast',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Baris Button Widget
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: () {
                            Navigator.pushNamed(context, AppRoutes.about);
                          },
                          icon: const Icon(Icons.person_search, size: 18),
                          label: const Text('Detail Profil'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      OutlinedButton.icon(
                        onPressed: () {
                          showModalBottomSheet(
                            context: context,
                            showDragHandle: true,
                            builder: (context) => Padding(
                              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Hubungi Marzhanda',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  const ListTile(
                                    leading: Icon(Icons.email),
                                    title: Text('Email Akademik'),
                                    subtitle: Text(
                                        'marzhanda.1482300089@student.ac.id'),
                                  ),
                                  const ListTile(
                                    leading: Icon(Icons.code),
                                    title: Text('GitHub'),
                                    subtitle: Text('github.com/marshaaaaaaanda'),
                                  ),
                                  const ListTile(
                                    leading: Icon(Icons.camera_alt),
                                    title: Text('Instagram'),
                                    subtitle: Text('@marshaaaaaaanda'),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                        icon: const Icon(Icons.mail_outline, size: 18),
                        label: const Text('Kontak'),
                      ),
                      const SizedBox(width: 4),
                      IconButton(
                        onPressed: () {
                          setState(() {
                            _isLiked = !_isLiked;
                            _likeCount += _isLiked ? 1 : -1;
                          });
                        },
                        icon: Icon(
                          _isLiked ? Icons.favorite : Icons.favorite_border,
                          color: _isLiked ? Colors.red : null,
                        ),
                      ),
                      Text('$_likeCount'),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // --- BAGIAN 1: LISTVIEW (Pendidikan & Pengalaman) ---
            const Row(
              children: [
                Icon(Icons.history_edu),
                SizedBox(width: 8),
                Text(
                  'Pendidikan & Pengalaman',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _experiences.length,
              itemBuilder: (context, index) {
                final exp = _experiences[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: CircleAvatar(child: Text('${index + 1}')),
                    title: Text(
                      exp['title']!,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                    subtitle: Text(
                      exp['subtitle']!,
                      style: const TextStyle(fontSize: 12),
                    ),
                    trailing: Text(
                      exp['year']!,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 24),

            // --- BAGIAN 2: GRIDVIEW (Galeri Proyek Portofolio) ---
            const Row(
              children: [
                Icon(Icons.grid_view_rounded),
                SizedBox(width: 8),
                Text(
                  'Proyek Portofolio',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Filter Kategori Interaktif (StatefulWidget)
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: categories.map((cat) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(cat),
                      selected: _selectedCategory == cat,
                      onSelected: (selected) {
                        setState(() {
                          _selectedCategory = cat;
                        });
                      },
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 12),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.78,
              ),
              itemCount: _filteredProjects.length,
              itemBuilder: (context, index) {
                final project = _filteredProjects[index];
                return InkWell(
                  borderRadius: BorderRadius.circular(12),
                  // Navigation menggunakan Routing Dynamic + membawa arguments
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      AppRoutes.projectDetail,
                      arguments: project,
                    );
                  },
                  child: Card(
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Hero + Image Network
                        Expanded(
                          child: Hero(
                            tag: 'project-${project.id}',
                            child: Image.network(
                              project.imageUrl,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .surfaceContainerHighest,
                                  child: const Center(
                                    child: Icon(Icons.image_not_supported),
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                project.category,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                project.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 6),
                              const Row(
                                children: [
                                  Text(
                                    'Lihat Detail',
                                    style: TextStyle(fontSize: 11),
                                  ),
                                  SizedBox(width: 4),
                                  Icon(Icons.arrow_forward, size: 12),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
