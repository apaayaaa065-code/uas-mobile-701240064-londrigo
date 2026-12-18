
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final nama = user?.displayName?.isNotEmpty == true
        ? user!.displayName!
        : 'Pelanggan Londrigo';

    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FC),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1677D2),
        foregroundColor: Colors.white,
        title: const Text(
          'Londrigo',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
            },
            icon: const Icon(Icons.logout),
            tooltip: 'Keluar',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Halo, $nama!',
              style: const TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: Color(0xFF17324D),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Selamat datang di Londrigo.',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 24),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: const Color(0xFF1677D2),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.local_laundry_service,
                    color: Colors.white,
                    size: 42,
                  ),
                  SizedBox(height: 14),
                  Text(
                    'Pakaian Bersih,\nHidup Lebih Praktis!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Nikmati layanan laundry dengan mudah '
                    'melalui Londrigo.',
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            const Text(
              'Layanan Kami',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF17324D),
              ),
            ),
            const SizedBox(height: 16),

            _serviceCard(
              icon: Icons.local_laundry_service,
              title: 'Cuci Kering',
              description: 'Layanan pencucian dan pengeringan pakaian.',
              price: 'Rp7.000 / kg',
            ),
            _serviceCard(
              icon: Icons.iron,
              title: 'Setrika',
              description: 'Pakaian rapi dan siap digunakan.',
              price: 'Rp5.000 / kg',
            ),
            _serviceCard(
              icon: Icons.checkroom,
              title: 'Cuci dan Setrika',
              description: 'Paket lengkap cuci, kering, dan setrika.',
              price: 'Rp10.000 / kg',
            ),

            const SizedBox(height: 20),

            const Center(
              child: Text(
                'Londrigo - Laundry jadi lebih mudah!',
                style: TextStyle(color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _serviceCard({
    required IconData icon,
    required String title,
    required String description,
    required String price,
  }) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 14),
      elevation: 2,
      child: ListTile(
        contentPadding: const EdgeInsets.all(14),
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFE4F1FF),
          child: Icon(icon, color: const Color(0xFF1677D2)),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Text(description),
        ),
        trailing: Text(
          price,
          style: const TextStyle(
            color: Color(0xFF1677D2),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
