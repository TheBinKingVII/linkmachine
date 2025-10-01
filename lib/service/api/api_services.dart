import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:submission/models/meal_model.dart';

class ApiServices {
  static const String _baseUrl = "www.themealdb.com/api/json/v1/1/";

  Future<Meal> getMealByName(String name) async {
    try {
      final response =  await http.get(Uri.parse("$_baseUrl/search.php?s=$name"));
      if (response.statusCode == 200) {
        return Meal.fromJson(jsonDecode(response.body));
      }else{
        throw _handleHttpError(response.statusCode);
      }
    } catch (e) {
      throw Exception("Gagal memuat daftar makanan, Periksa Koneksi Anda");
    }
  }
  String _handleHttpError(int statusCode) {
    switch (statusCode) {
      case 400:
        return "Permintaan tidak valid. Coba lagi.";
      case 404:
        return "Data tidak ditemukan.";
      case 500:
        return "Terjadi kesalahan pada server. Silakan coba beberapa saat lagi.";
      default:
        return "Terjadi kesalahan (kode: $statusCode).";
    }
  }
}
