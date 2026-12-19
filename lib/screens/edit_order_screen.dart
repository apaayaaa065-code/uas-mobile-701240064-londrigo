
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class EditOrderScreen extends StatefulWidget {
  final String orderId;
  final Map<String, dynamic> order;

  const EditOrderScreen({
    super.key,
    required this.orderId,
    required this.order,
  });

  @override
  State<EditOrderScreen> createState() => _EditOrderScreenState();
}

class _EditOrderScreenState extends State<EditOrderScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController namaController;
  late TextEditingController hpController;
  late TextEditingController alamatController;
  late TextEditingController catatanController;
  late TextEditingController jadwalController;

  bool isLoading = false;

  @override
  void initState() {
    super.initState();

    namaController = TextEditingController(
      text: widget.order['customerName']?.toString() ?? '',
    );

    hpController = TextEditingController(
      text: widget.order['phone']?.toString() ?? '',
    );

    alamatController = TextEditingController(
      text: widget.order['address']?.toString() ?? '',
    );

    catatanController = TextEditingController(
      text: widget.order['notes']?.toString() ?? '',
    );

    jadwalController = TextEditingController(
      text: widget.order['schedule']?.toString() ?? '',
    );
  }

  @override
  void dispose() {
    namaController.dispose();
    hpController.dispose();
    alamatController.dispose();
    catatanController.dispose();
    jadwalController.dispose();
    super.dispose();
  }

  Future<void> simpanPerubahan() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      isLoading = true;
    });

    try {
      await FirebaseFirestore.instance
          .collection('orders')
          .doc(widget.orderId)
          .update({
        'customerName': namaController.text.trim(),
        'phone': hpController.text.trim(),
        'address': alamatController.text.trim(),
        'notes': catatanController.text.trim(),
        'schedule': jadwalController.text.trim(),
        'updatedAt': FieldValue.serverTimestamp(),
      });

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pesanan berhasil diperbarui.'),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal memperbarui pesanan: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  Widget buildField({
    required String label,
    required TextEditingController controller,
    required IconData icon,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        validator: validator ??
            (value) {
              if (value == null || value.trim().isEmpty) {
                return '$label tidak boleh kosong';
              }
              return null;
            },
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FC),
      appBar: AppBar(
        title: const Text('Edit Pesanan'),
        backgroundColor: const Color(0xFF1677D2),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Ubah Informasi Pesanan',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF17324D),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Pastikan informasi yang kamu masukkan sudah benar.',
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 24),

              buildField(
                label: 'Nama Pelanggan',
                controller: namaController,
                icon: Icons.person_outline,
              ),

              buildField(
                label: 'Nomor HP',
                controller: hpController,
                icon: Icons.phone_outlined,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Nomor HP tidak boleh kosong';
                  }
                  if (!RegExp(r'^[0-9+ -]{8,20}$')
                      .hasMatch(value.trim())) {
                    return 'Masukkan nomor HP yang valid';
                  }
                  return null;
                },
              ),

              buildField(
                label: 'Alamat Penjemputan',
                controller: alamatController,
                icon: Icons.location_on_outlined,
                maxLines: 3,
              ),

              buildField(
                label: 'Jadwal Laundry',
                controller: jadwalController,
                icon: Icons.calendar_month_outlined,
              ),

              buildField(
                label: 'Catatan',
                controller: catatanController,
                icon: Icons.notes_outlined,
                maxLines: 3,
                validator: (_) => null,
              ),

              const SizedBox(height: 12),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: isLoading ? null : simpanPerubahan,
                  icon: isLoading
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.save_outlined),
                  label: Text(
                    isLoading ? 'Menyimpan...' : 'Simpan Perubahan',
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1677D2),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
