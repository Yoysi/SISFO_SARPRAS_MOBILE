class Barang {
  final int id;
  final String nama;
  final String no;
  final String? image;
  final String status;
  final int stok;
  //final String categoryId;
  final String categoryName;

  Barang({
    required this.id,
    required this.nama,
    required this.no,
    required this.image,
    required this.status,
    required this.stok,
    //required this.categoryId,
    required this.categoryName,
  });

  factory Barang.fromJson(Map<String, dynamic> json) {
  return Barang(
    id: json['id'],
    nama: json['nama'],
    no: json['no'],
    image: json['image'],
    status: json['status'],
    stok: json['stok'],
    categoryName: json['category'] != null
        ? json['category']['nama']
        : 'Tidak ada kategori',
  );
}

}
