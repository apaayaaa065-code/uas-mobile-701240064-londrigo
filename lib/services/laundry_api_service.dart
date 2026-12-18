
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/service.dart';

class LaundryApiService {
  static const String baseUrl =
      'https://6b24ecb2b0d81f3ce2a09be7.mockapi.io/SERVICES';

  Future<List<Service>> getServices() async {
    final response = await http.get(
      Uri.parse(baseUrl),
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);

      // Ambil hanya data layanan laundry yang lengkap.
      return data
          .where((item) =>
              item['category'] != null &&
              item['price'] != null &&
              item['description'] != null)
          .map((item) => Service.fromJson(item))
          .toList();
    } else {
      throw Exception('Gagal mengambil data layanan');
    }
  }
}













