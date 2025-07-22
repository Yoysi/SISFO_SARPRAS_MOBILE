class Peminjaman {
  final int id;
  final String barangName;
  final String status;
  final String statusPengembalian;

  Peminjaman({
    required this.id,
    required this.barangName,
    required this.status,
    required this.statusPengembalian,
  });

  factory Peminjaman.fromJson(Map<String, dynamic> json) {
    return Peminjaman(
      id: json['id'],
      barangName: json['barang']?['nama'] ?? '-',
      status: json['status'] ?? '-',
      statusPengembalian: json['pengembalian']?['status'] ?? 'belum',
    );
  }
}
