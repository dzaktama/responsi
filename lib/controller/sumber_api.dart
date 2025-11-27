import 'dart:convert';
import 'package:http/http.dart' as http;

class SumberApi {
  static const String _baseUrl = 'https://restaurant-api.dicoding.dev';

  Future<List<dynamic>> ambilDaftarRestoran() async {
    final respon = await http.get(Uri.parse('$_baseUrl/list'));
    if (respon.statusCode == 200) {
      final json = jsonDecode(respon.body);
      return json['restaurants'];
    } else {
      throw Exception('Gagal memuat daftar restoran');
    }
  }

  Future<Map<String, dynamic>> ambilDetailRestoran(String id) async {
    final respon = await http.get(Uri.parse('$_baseUrl/detail/$id'));
    if (respon.statusCode == 200) {
      final json = jsonDecode(respon.body);
      return json['restaurant'];
    } else {
      throw Exception('Gagal memuat detail restoran');
    }
  }

  Future<List<dynamic>> cariRestoran(String kueri) async {
    final respon = await http.get(Uri.parse('$_baseUrl/search?q=$kueri'));
    if (respon.statusCode == 200) {
      final json = jsonDecode(respon.body);
      return json['restaurants'];
    } else {
      throw Exception('Gagal mencari restoran');
    }
  }
}