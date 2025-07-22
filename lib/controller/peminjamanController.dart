import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/barang.dart';
import '../model/peminjaman.dart'; // ← Tambahan

class PeminjamanController extends GetxController {
  final Dio dio = Dio(BaseOptions(connectTimeout: const Duration(seconds: 10)));
  final String _apiUrl = "http://127.0.0.1:8000/api/peminjaman/";
  final String _barangUrl = "http://127.0.0.1:8000/api/barangs"; 

  String _message = "";

  /// ⬇ Tambahan: variabel observabel untuk list barang
  var barangList = <Barang>[].obs;

  /// ⬇ Tambahan: ambil semua barang dari API
  Future<void> fetchBarangList() async {
  try {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    if (token == null) {
      print("Token tidak ditemukan");
      return;
    }

    final response = await dio.get(
      _barangUrl,
      options: Options(
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      ),
    );

    if (response.statusCode == 200) {
      List data = response.data;
      barangList.value = data.map((e) => Barang.fromJson(e)).toList();
    }
  } catch (e) {
    print("Gagal mengambil data barang: $e");
  }
}

  Future<void> pinjamBarang(BuildContext context, int barangId) async {
    bool response = await kirimPermintaanPeminjaman(barangId);

    if (response) {
      await showMessage(
        context: context,
        title: "Sukses",
        message: "Permintaan peminjaman berhasil dikirim.",
      );
    } else {
      await showMessage(
        context: context,
        title: "Gagal",
        message: _message,
      );
    }
  }

  Future<bool> kirimPermintaanPeminjaman(int barangId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');

      if (token == null) {
        _message = "Token tidak ditemukan. Harap login ulang.";
        return false;
      }

      Map<String, dynamic> requestData = {
        'barang_id': barangId,
      };

      print("Token: $token");
      print("Request: $requestData");

      final response = await dio.post(
        _apiUrl,
        data: requestData,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
            'Accept': 'application/json',
          },
        ),
      );

      return response.statusCode == 200;
    } catch (e) {
      print("Peminjaman error: $e");
      _message = "Terjadi kesalahan saat mengirim permintaan.";
      return false;
    }
  }

  // ... method lain tetap
Future<void> showMessage({
  required BuildContext context,
  required String title,
  required String message,
}) {
  return showCupertinoDialog(
    context: context,
    builder: (context) {
      return CupertinoAlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          CupertinoDialogAction(
            child: const Text("OK"),
            onPressed: () => Get.back(),
          )
        ],
      );
    },
  );
}

Future<List<Barang>> getBarangList() async {
  try {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token');

    if (token == null) {
      print("Token tidak ditemukan");
      return [];
    }

    final response = await dio.get(
      _barangUrl,
      options: Options(
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      ),
    );

    if (response.statusCode == 200) {
      List data = response.data;
      return data.map((e) => Barang.fromJson(e)).toList();
    }
  } catch (e) {
    print("Gagal mengambil data barang: $e");
  }
  return [];
}

Future<List<Peminjaman>> getPeminjamanUser() async {
  final prefs = await SharedPreferences.getInstance();
  final token = prefs.getString('token');

  final response = await dio.get(
    'http://127.0.0.1:8000/api/peminjaman/user',
    options: Options(headers: {'Authorization': 'Bearer $token'}),
  );

  print("DATA PEMINJAMAN: ${response.data}");

  final data = response.data as List;
  return data.map((e) => Peminjaman.fromJson(e)).toList();
}



}