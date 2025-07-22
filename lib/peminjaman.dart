import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '/controller/peminjamanController.dart';
import '/controller/pengembalianController.dart';
import '/model/barang.dart';
import '/model/peminjaman.dart';

class PeminjamanPage extends StatefulWidget {
  const PeminjamanPage({super.key});

  @override
  State<PeminjamanPage> createState() => _PeminjamanPageState();
}

class _PeminjamanPageState extends State<PeminjamanPage> {
  final controller = Get.put(PeminjamanController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Peminjaman Barang")),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text("Daftar Barang", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            FutureBuilder<List<Barang>>(
              future: controller.getBarangList(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(child: Text("Error: ${snapshot.error}"));
                }
                final barangs = snapshot.data ?? [];
                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: barangs.length,
                  itemBuilder: (context, index) {
                    final barang = barangs[index];
                    return Card(
                      margin: const EdgeInsets.all(10),
                      child: ListTile(
                        leading: barang.image != null
                            ? Image.network(
                                "http://127.0.0.1:8000/${barang.image!}",
                                width: 50,
                                fit: BoxFit.cover,
                              )
                            : const Icon(Icons.image),
                        title: Text(barang.nama),
                        subtitle: Text("Kategori: ${barang.categoryName}"),
                        trailing: ElevatedButton(
                          onPressed: () async {
                            await controller.pinjamBarang(context, barang.id);
                            setState(() {}); // refresh UI
                          },
                          child: const Text("Pinjam"),
                        ),
                      ),
                    );
                  },
                );
              },
            ),

            const Divider(),

            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text("Sedang Dipinjam", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            FutureBuilder<List<Peminjaman>>(
              future: controller.getPeminjamanUser(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(child: Text("Error: ${snapshot.error}"));
                }
                final peminjamans = snapshot.data ?? [];

                return ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: peminjamans.length,
                  itemBuilder: (context, index) {
                    final p = peminjamans[index];
                    return Card(
                      margin: const EdgeInsets.all(10),
                      child: ListTile(
                        title: Text(p.barangName),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Status: ${p.status}"),
                            Text("Pengembalian: ${p.statusPengembalian}"),
                            if (p.status == 'diterima' && p.statusPengembalian == 'belum')
                              ElevatedButton(
                                onPressed: () async {
                                  final pengembalianController = Get.put(PengembalianController());
                                  await pengembalianController.kirimPermintaanPengembalian(p.id);
                                  setState(() {}); // refresh tampilan agar status ter-update
                                },
                                child: const Text("Kembalikan Barang"),
                              ),
                          ],
                        ),
                        trailing: Text(
                          p.statusPengembalian == 'dikembalikan' ? 'Selesai' : 'Sedang Dipinjam',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
                          