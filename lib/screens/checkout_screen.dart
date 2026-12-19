
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';

import '../providers/cart_provider.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();

  final _namaController = TextEditingController();
  final _teleponController = TextEditingController();
  final _alamatController = TextEditingController();
  final _catatanController = TextEditingController();

  String? _jadwal;
  String? _metodePembayaran;
  bool _isLoading = false;

  Future<void> _pilihJadwal() async {
    final tanggal = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 30)),
    );

    if (tanggal == null || !mounted) return;

    final waktu = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 9, minute: 0),
    );

    if (waktu == null || !mounted) return;

    setState(() {
      _jadwal =
          '${tanggal.day}/${tanggal.month}/${tanggal.year} '
          '${waktu.format(context)}';
    });
  }

  Future<void> _simpanPesanan() async {
    if (!_formKey.currentState!.validate()) return;

    if (_jadwal == null || _metodePembayaran == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Lengkapi jadwal dan metode pembayaran.'),
        ),
      );
      return;
    }

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final cart = context.read<CartProvider>();

    if (cart.items.isEmpty) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final daftarLayanan = cart.items.entries.map((entry) {
        final service = cart.getService(entry.key)!;

        return {
          'serviceId': service.id,
          'name': service.name,
          'category': service.category,
          'price': service.price,
          'quantity': entry.value,
          'subtotal': service.price * entry.value,
        };
      }).toList();

      await FirebaseFirestore.instance.collection('orders').add({
        'userId': user.uid,
        'customerName': _namaController.text.trim(),
        'phone': _teleponController.text.trim(),
        'address': _alamatController.text.trim(),
        'notes': _catatanController.text.trim(),
        'schedule': _jadwal,
        'paymentMethod': _metodePembayaran,
        'items': daftarLayanan,
        'totalPrice': cart.totalPrice,
        'status': 'Menunggu Konfirmasi',
        'createdAt': FieldValue.serverTimestamp(),
      });

      cart.clearCart();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pesanan berhasil dibuat!'),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal menyimpan pesanan: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _namaController.dispose();
    _teleponController.dispose();
    _alamatController.dispose();
    _catatanController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FC),
      appBar: AppBar(
        title: const Text('Checkout'),
        backgroundColor: const Color(0xFF1677D2),
        foregroundColor: Colors.white,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Informasi Pelanggan',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF17324D),
              ),
            ),
            const SizedBox(height: 18),

            _buildField(
              controller: _namaController,
              label: 'Nama Lengkap',
              icon: Icons.person,
            ),
            const SizedBox(height: 14),

            _buildField(
              controller: _teleponController,
              label: 'Nomor HP',
              icon: Icons.phone,
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 14),

            _buildField(
              controller: _alamatController,
              label: 'Alamat Penjemputan',
              icon: Icons.location_on,
              maxLines: 3,
            ),
            const SizedBox(height: 14),

            _buildField(
              controller: _catatanController,
              label: 'Catatan Tambahan (Opsional)',
              icon: Icons.note,
              requiredField: false,
              maxLines: 2,
            ),
            const SizedBox(height: 20),

            const Text(
              'Jadwal Laundry',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            OutlinedButton.icon(
              onPressed: _pilihJadwal,
              icon: const Icon(Icons.calendar_month),
              label: Text(_jadwal ?? 'Pilih tanggal dan waktu'),
            ),
            const SizedBox(height: 20),

            const Text(
              'Metode Pembayaran',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            DropdownButtonFormField<String>(
              initialValue: _metodePembayaran,
              decoration: const InputDecoration(
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(),
              ),
              hint: const Text('Pilih metode pembayaran'),
              items: const [
                DropdownMenuItem(
                  value: 'Tunai (COD)',
                  child: Text('Tunai (COD)'),
                ),
                DropdownMenuItem(
                  value: 'Transfer Bank',
                  child: Text('Transfer Bank'),
                ),
              ],
              onChanged: (value) {
                setState(() {
                  _metodePembayaran = value;
                });
              },
              validator: (value) =>
                  value == null ? 'Pilih metode pembayaran' : null,
            ),
            const SizedBox(height: 28),

            SizedBox(
              height: 52,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _simpanPesanan,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1677D2),
                  foregroundColor: Colors.white,
                ),
                child: _isLoading
                    ? const CircularProgressIndicator(
                        color: Colors.white,
                      )
                    : const Text(
                        'Buat Pesanan',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
    bool requiredField = true,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      validator: (value) {
        if (requiredField && (value == null || value.trim().isEmpty)) {
          return '$label wajib diisi';
        }

        if (label == 'Nomor HP' &&
            value != null &&
            value.trim().isNotEmpty &&
            value.trim().length < 10) {
          return 'Nomor HP minimal 10 digit';
        }

        return null;
      },
    );
  }
}
