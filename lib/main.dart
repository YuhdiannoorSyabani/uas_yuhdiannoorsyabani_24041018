import 'package:flutter/material.dart';

void main() {
  runApp(const AsramaWebApp());
}

class AsramaWebApp extends StatelessWidget {
  const AsramaWebApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Portal Asrama',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0F766E)),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF4F6F8),
      ),
      home: const MainShell(),
    );
  }
}

/// Shell utama: AppBar + navigasi 4 halaman (responsif desktop & mobile)
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;

  static const List<String> _navTitles = [
    'Dashboard',
    'Penghuni',
    'Kas & Iuran',
    'Info Wi-Fi',
  ];

  static const List<IconData> _navIcons = [
    Icons.dashboard_outlined,
    Icons.people_outline,
    Icons.account_balance_wallet_outlined,
    Icons.wifi_outlined,
  ];

  void _onNavigate(int index) {
    setState(() => _selectedIndex = index);
  }

  Widget _buildBody() {
    switch (_selectedIndex) {
      case 0:
        return DashboardPage(onQuickNavigate: _onNavigate);
      case 1:
        return const PenghuniPage();
      case 2:
        return const KasPage();
      case 3:
        return const WifiInfoPage();
      default:
        return DashboardPage(onQuickNavigate: _onNavigate);
    }
  }

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    final bool isDesktop = width >= 800;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 1,
        title: const Row(
          children: [
            Icon(Icons.home_work_rounded, color: Color(0xFF0F766E)),
            SizedBox(width: 10),
            Text(
              'Portal Asrama',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
          ],
        ),
        // Navigasi horizontal di layar desktop
        actions: isDesktop
            ? [
                ...List.generate(_navTitles.length, (i) {
                  final bool isActive = _selectedIndex == i;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: TextButton.icon(
                      onPressed: () => _onNavigate(i),
                      icon: Icon(
                        _navIcons[i],
                        size: 18,
                        color: isActive
                            ? const Color(0xFF0F766E)
                            : Colors.black54,
                      ),
                      label: Text(
                        _navTitles[i],
                        style: TextStyle(
                          fontWeight: isActive
                              ? FontWeight.bold
                              : FontWeight.normal,
                          color: isActive
                              ? const Color(0xFF0F766E)
                              : Colors.black87,
                        ),
                      ),
                    ),
                  );
                }),
                const SizedBox(width: 16),
              ]
            : null,
      ),
      // Drawer otomatis aktif saat layar mobile/tablet kecil
      drawer: isDesktop
          ? null
          : Drawer(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  const DrawerHeader(
                    decoration: BoxDecoration(color: Color(0xFF0F766E)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Icon(
                          Icons.home_work_rounded,
                          color: Colors.white,
                          size: 36,
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Portal Asrama',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Mode Demo (Tanpa Database)',
                          style: TextStyle(color: Colors.white70, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  ...List.generate(_navTitles.length, (i) {
                    return ListTile(
                      leading: Icon(_navIcons[i]),
                      title: Text(_navTitles[i]),
                      selected: _selectedIndex == i,
                      selectedColor: const Color(0xFF0F766E),
                      onTap: () {
                        Navigator.pop(context);
                        _onNavigate(i);
                      },
                    );
                  }),
                ],
              ),
            ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: _buildBody(),
          ),
        ),
      ),
    );
  }
}

/// ========================
/// DUMMY DATA (Tanpa DB)
/// ========================
class DummyData {
  static const List<Map<String, String>> penghuni = [
    {'nama': 'Ahmad Fauzi', 'kamar': 'A-01', 'status': 'Lunas'},
    {'nama': 'Budi Santoso', 'kamar': 'A-02', 'status': 'Belum'},
    {'nama': 'Dimas Pratama', 'kamar': 'B-01', 'status': 'Lunas'},
    {'nama': 'Rizky Hidayat', 'kamar': 'B-02', 'status': 'Lunas'},
    {'nama': 'Fajar Nugroho', 'kamar': 'C-01', 'status': 'Belum'},
  ];

  static const List<Map<String, String>> transaksiKas = [
    {
      'judul': 'Iuran Bulanan (12 Penghuni)',
      'kategori': 'Operas',
      'nominal': '+ Rp 1.800.000',
    },
    {
      'judul': 'Bayar Tagihan Wi-Fi',
      'kategori': 'Operas',
      'nominal': '- Rp 350.000',
    },
    {
      'judul': 'Perbaikan Lampu Lorong',
      'kategori': 'Sarpras',
      'nominal': '- Rp 120.000',
    },
    {
      'judul': 'Konsumsi Rapat Asrama',
      'kategori': 'Agenda',
      'nominal': '- Rp 200.000',
    },
  ];
}

/// ========================
/// PAGE 1: HOME / DASHBOARD
/// ========================
class DashboardPage extends StatelessWidget {
  final ValueChanged<int> onQuickNavigate;

  const DashboardPage({super.key, required this.onQuickNavigate});

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.sizeOf(context).width;
    final int crossAxisCount = width >= 900 ? 4 : (width >= 600 ? 2 : 1);

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Banner sambutan
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF0F766E), Color(0xFF14B8A6)],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Selamat Datang di Dashboard',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Ringkasan operasional asrama bulan ini menggunakan data dummy lokal.',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () => onQuickNavigate(1),
                      icon: const Icon(Icons.people_outline, size: 18),
                      label: const Text('Lihat Penghuni'),
                    ),
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: const BorderSide(color: Colors.white70),
                      ),
                      onPressed: () => onQuickNavigate(2),
                      icon: const Icon(Icons.wallet_outlined, size: 18),
                      label: const Text('Cek Kas'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Grid kartu statistik responsif
          GridView.count(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            childAspectRatio: width >= 600 ? 1.8 : 2.8,
            children: const [
              _StatCard(
                title: 'Saldo Kas',
                value: 'Rp 3.450.000',
                icon: Icons.account_balance_wallet,
                color: Color(0xFF0F766E),
              ),
              _StatCard(
                title: 'Total Penghuni',
                value: '5 Aktif',
                icon: Icons.people,
                color: Color(0xFF2563EB),
              ),
              _StatCard(
                title: 'Iuran Lunas',
                value: '3 / 5',
                icon: Icons.check_circle,
                color: Color(0xFF16A34A),
              ),
              _StatCard(
                title: 'Status Wi-Fi',
                value: 'Online',
                icon: Icons.wifi,
                color: Color(0xFF7C3AED),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Pengumuman & aktivitas singkat
          Card(
            color: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: BorderSide(color: Colors.grey.shade200),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Pengumuman Singkat',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  const ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(
                      Icons.campaign_outlined,
                      color: Color(0xFF0F766E),
                    ),
                    title: Text('Kerja Bakti Akhir Pekan'),
                    subtitle: Text(
                      'Sabtu, pukul 08.00 WIB di area halaman depan.',
                    ),
                  ),
                  const Divider(),
                  const ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(
                      Icons.lock_reset_outlined,
                      color: Colors.orange,
                    ),
                    title: Text('Jadwal Rotasi Password Wi-Fi'),
                    subtitle: Text(
                      'Pembaruan dilakukan setiap tanggal 1 awal bulan.',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: color.withValues(alpha: 0.12),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// ========================
/// PAGE 2: DATA PENGHUNI
/// ========================
class PenghuniPage extends StatelessWidget {
  const PenghuniPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Daftar Penghuni (Dummy Data)',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.separated(
                itemCount: DummyData.penghuni.length,
                separatorBuilder: (_, _) => const Divider(),
                itemBuilder: (context, index) {
                  final item = DummyData.penghuni[index];
                  final isLunas = item['status'] == 'Lunas';
                  return ListTile(
                    leading: CircleAvatar(child: Text(item['kamar']!)),
                    title: Text(item['nama']!),
                    subtitle: Text('Kamar ${item['kamar']}'),
                    trailing: Chip(
                      label: Text(
                        item['status']!,
                        style: TextStyle(
                          color: isLunas
                              ? Colors.green.shade800
                              : Colors.red.shade800,
                          fontSize: 12,
                        ),
                      ),
                      backgroundColor: isLunas
                          ? Colors.green.shade50
                          : Colors.red.shade50,
                      side: BorderSide.none,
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

/// ========================
/// PAGE 3: KAS & IURAN
/// ========================
class KasPage extends StatelessWidget {
  const KasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Rekap Kas & Transaksi',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.separated(
                itemCount: DummyData.transaksiKas.length,
                separatorBuilder: (_, _) => const Divider(),
                itemBuilder: (context, index) {
                  final trx = DummyData.transaksiKas[index];
                  final isMasuk = trx['nominal']!.startsWith('+');
                  return ListTile(
                    leading: Icon(
                      isMasuk ? Icons.arrow_downward : Icons.arrow_upward,
                      color: isMasuk ? Colors.green : Colors.red,
                    ),
                    title: Text(trx['judul']!),
                    subtitle: Text('Pos: ${trx['kategori']}'),
                    trailing: Text(
                      trx['nominal']!,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: isMasuk
                            ? Colors.green.shade700
                            : Colors.red.shade700,
                      ),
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

/// ========================
/// PAGE 4: INFO WI-FI
/// ========================
class WifiInfoPage extends StatelessWidget {
  const WifiInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Card(
        color: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(color: Colors.grey.shade200),
        ),
        child: const Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.wifi, color: Color(0xFF0F766E), size: 28),
                  SizedBox(width: 10),
                  Text(
                    'Informasi Jaringan & Tata Tertib',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              SizedBox(height: 16),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text('Nama Jaringan (SSID)'),
                subtitle: Text('Asrama_WiFi_5G (Contoh Dummy)'),
              ),
              Divider(),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text('Jadwal Ganti Password'),
                subtitle: Text('Setiap tanggal 1 pukul 00.00 WIB.'),
              ),
              Divider(),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text('Catatan Penggunaan'),
                subtitle: Text(
                  'Gunakan jaringan secara wajar dan laporkan kendala ke pengurus.',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
