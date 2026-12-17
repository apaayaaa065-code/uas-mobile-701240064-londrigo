import 'package:flutter/material.dart';

void main() {
  runApp(const LondrigoApp());
}

class LondrigoApp extends StatelessWidget {
  const LondrigoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Londrigo',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F8FC),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1677D2),
          primary: const Color(0xFF1677D2),
          secondary: const Color(0xFF64B5F6),
          surface: Colors.white,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1677D2),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Londrigo',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.notifications_outlined),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Halo, Selamat Datang! 👋',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF17324D),
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Laundry bersih, praktis, dan terpercaya.',
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF1677D2),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Pakaian Bersih\nTanpa Ribet!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Pesan layanan laundry sekarang.',
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                  SizedBox(height: 15),
                  Icon(
                    Icons.local_laundry_service,
                    color: Colors.white,
                    size: 55,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              'Layanan Kami',
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: Color(0xFF17324D),
              ),
            ),
            const SizedBox(height: 15),
            serviceCard(
              'Cuci Kering',
              'Rp25.000 / paket',
              Icons.local_laundry_service,
            ),
            serviceCard(
              'Cuci Lipat',
              'Rp35.000 / paket',
              Icons.dry_cleaning,
            ),
            serviceCard(
              'Cuci Setrika',
              'Rp8.000 / kg',
              Icons.iron,
            ),
            serviceCard(
              'Setrika',
              'Rp6.000 / kg',
              Icons.checkroom,
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFF1677D2),
        unselectedItemColor: Colors.grey,
        currentIndex: 0,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Keranjang',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: 'Pesanan',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }

  Widget serviceCard(String name, String price, IconData icon) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 1,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(10),
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFEAF4FF),
          child: Icon(icon, color: const Color(0xFF1677D2)),
        ),
        title: Text(
          name,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF17324D),
          ),
        ),
        subtitle: Text(
          price,
          style: const TextStyle(color: Color(0xFF1677D2)),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          color: Color(0xFF1677D2),
          size: 16,
        ),
      ),
    );
  }
}
