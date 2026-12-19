import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'edit_order_screen.dart';

class OrderDetailScreen extends StatelessWidget {
  final String orderId;
  final Map<String, dynamic> order;

  const OrderDetailScreen({
    super.key,
    required this.orderId,
    required this.order,
  });

  String formatRupiah(int value) {
    return 'Rp${value.toString().replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (match) => '.',
    )}';
  }

  Widget buildInfo(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Color(0xFF17324D),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> hapusPesanan(BuildContext context) async {
    final konfirmasi = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hapus Pesanan?'),
        content: const Text(
          'Apakah kamu yakin ingin menghapus pesanan ini? '
          'Data yang sudah dihapus tidak dapat dikembalikan.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext, false);
            },
            child: const Text('Batal'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              Navigator.pop(dialogContext, true);
            },
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (konfirmasi != true) return;
    if (!context.mounted) return;

    try {
      final messenger = ScaffoldMessenger.of(context);

      await FirebaseFirestore.instance
          .collection('orders')
          .doc(orderId)
          .delete();

      if (!context.mounted) return;

      Navigator.pop(context);

      messenger.showSnackBar(
        const SnackBar(
          content: Text('Pesanan berhasil dihapus.'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal menghapus pesanan: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final items = (order['items'] as List<dynamic>?) ?? [];

    final total =
        (order['totalPrice'] as num?)?.toInt() ?? 0;

    final status =
        order['status']?.toString() ?? '-';

    final bisaDihapus =
        status == 'Menunggu Konfirmasi';

    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FC),
      appBar: AppBar(
        title: const Text('Detail Pesanan'),
        backgroundColor: const Color(0xFF1677D2),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // INFORMASI PELANGGAN
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Informasi Pelanggan',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 18),
                  buildInfo('ID Pesanan', orderId),
                  buildInfo(
                    'Nama Pelanggan',
                    order['customerName']?.toString() ?? '-',
                  ),
                  buildInfo(
                    'Nomor HP',
                    order['phone']?.toString() ?? '-',
                  ),
                  buildInfo(
                    'Alamat Penjemputan',
                    order['address']?.toString() ?? '-',
                  ),
                  buildInfo(
                    'Catatan',
                    order['notes']?.toString().isNotEmpty == true
                        ? order['notes'].toString()
                        : 'Tidak ada catatan',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // INFORMASI LAUNDRY
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Informasi Laundry',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 18),
                  buildInfo(
                    'Jadwal Laundry',
                    order['schedule']?.toString() ?? '-',
                  ),
                  buildInfo(
                    'Metode Pembayaran',
                    order['paymentMethod']?.toString() ?? '-',
                  ),
                  buildInfo('Status Pesanan', status),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // DAFTAR LAYANAN
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Daftar Layanan',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),

                  ...items.map((item) {
                    final data =
                        Map<String, dynamic>.from(item as Map);

                    final nama =
                        data['name']?.toString() ?? '-';

                    final jumlah =
                        (data['quantity'] as num?)?.toInt() ?? 0;

                    final subtotal =
                        (data['subtotal'] as num?)?.toInt() ?? 0;

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Text(
                                  nama,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text('$jumlah kg'),
                              ],
                            ),
                          ),
                          Text(formatRupiah(subtotal)),
                        ],
                      ),
                    );
                  }),

                  const Divider(height: 24),

                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Total Pembayaran',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        formatRupiah(total),
                        style: const TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1677D2),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
// TOMBOL EDIT PESANAN
if (bisaDihapus) ...[
  SizedBox(
    width: double.infinity,
    height: 50,
    child: ElevatedButton.icon(
      onPressed: () async {
        final berhasil = await Navigator.push<bool>(
          context,
          MaterialPageRoute(
            builder: (context) => EditOrderScreen(
              orderId: orderId,
              order: order,
            ),
          ),
        );

        if (berhasil == true && context.mounted) {
          Navigator.pop(context, true);
        }
      },
      icon: const Icon(Icons.edit_outlined),
      label: const Text('Edit Pesanan'),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF1677D2),
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    ),
  ),
  const SizedBox(height: 12),
],
            // TOMBOL HAPUS PESANAN
            if (bisaDihapus) ...[
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: () => hapusPesanan(context),
                  icon: const Icon(Icons.delete_outline),
                  label: const Text('Hapus Pesanan'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ],

            // TOMBOL KEMBALI
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('Kembali ke Riwayat Pesanan'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
