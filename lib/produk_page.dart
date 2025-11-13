import 'package:flutter/material.dart';
import 'produk_form.dart';
import 'produk_detail.dart';

class ProdukPage extends StatefulWidget {
  const ProdukPage({Key? key}) : super(key: key);

  @override
  _ProdukPageState createState() => _ProdukPageState();
}

class _ProdukPageState extends State<ProdukPage> {
  // List data produk yang akan ditampilkan
  List<Map<String, dynamic>> _produkList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Produk'),
        actions: [
          GestureDetector(
            child: const Padding(
              padding: EdgeInsets.all(8.0),
              child: Icon(Icons.add),
            ),
            onTap: () async {
              // buka halaman form dan tunggu hasilnya
              final hasil = await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProdukForm()),
              );

              // jika form mengirim data, tambahkan ke list
              if (hasil != null && hasil is Map<String, dynamic>) {
                setState(() {
                  _produkList.add(hasil);
                });
              }
            },
          ),
        ],
      ),
      body: _produkList.isEmpty
          ? const Center(
              child: Text(
                'Belum ada data produk.\nTekan tombol + untuk menambah.',
                textAlign: TextAlign.center,
              ),
            )
          : ListView.builder(
              itemCount: _produkList.length,
              itemBuilder: (context, index) {
                final produk = _produkList[index];
                return ItemProduk(
                  kodeProduk: produk['kode'],
                  namaProduk: produk['nama'],
                  harga: int.tryParse(produk['harga'].toString()) ?? 0,
                );
              },
            ),
    );
  }
}

// ====================================================
// Class ItemProduk
// ====================================================
class ItemProduk extends StatelessWidget {
  final String? kodeProduk;
  final String? namaProduk;
  final int? harga;

  const ItemProduk({Key? key, this.kodeProduk, this.namaProduk, this.harga})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        child: ListTile(
          title: Text(
            "$kodeProduk - $namaProduk",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text("Harga: Rp${harga?.toString() ?? '0'}"),
        ),
      ),
      onTap: () {
        // buka halaman detail
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProdukDetail(
              kodeProduk: kodeProduk,
              namaProduk: namaProduk,
              harga: harga,
            ),
          ),
        );
      },
    );
  }
}
