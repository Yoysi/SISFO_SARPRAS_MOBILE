import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PengembalianController extends GetxController {
  final Dio dio = Dio();

  Future<void> kirimPermintaanPengembalian(int peminjamanId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token');

      final response = await dio.post(
        'http://127.0.0.1:8000/api/peminjaman/$peminjamanId/pengembalian',
          options: Options(
            headers: {
              'Authorization': 'Bearer $token',
          },
        ),
      );

      if (response.statusCode == 200) {
        Get.snackbar('Sukses', 'Permintaan pengembalian berhasil dikirim');
      } else {
        Get.snackbar('Gagal', 'Terjadi kesalahan');
      }
    } catch (e) {
      print(e);
      Get.snackbar('Error', 'Gagal mengirim pengembalian');
    }
  }
}
