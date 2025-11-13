import 'package:flutter/material.dart';

class ProdukForm extends StatefulWidget {
  const ProdukForm({Key? key}) : super(key: key);

  @override
  _ProdukFormState createState() => _ProdukFormState();
}

class _ProdukFormState extends State<ProdukForm> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _kodeController = TextEditingController();
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _hargaController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Form Produk')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Textfield Kode Produk
              TextFormField(
                controller: _kodeController,
                decoration: const InputDecoration(labelText: "Kode Produk"),
                validator: (value) =>
                    value!.isEmpty ? "Kode produk tidak boleh kosong" : null,
              ),
              const SizedBox(height: 10),

              // Textfield Nama Produk
              TextFormField(
                controller: _namaController,
                decoration: const InputDecoration(labelText: "Nama Produk"),
                validator: (value) =>
                    value!.isEmpty ? "Nama produk tidak boleh kosong" : null,
              ),
              const SizedBox(height: 10),

              // Textfield Harga Produk
              TextFormField(
                controller: _hargaController,
                decoration: const InputDecoration(labelText: "Harga"),
                keyboardType: TextInputType.number,
                validator: (value) =>
                    value!.isEmpty ? "Harga tidak boleh kosong" : null,
              ),
              const SizedBox(height: 30),

              Center(
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.save),
                  label: const Text("Simpan"),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      // kirim data ke halaman sebelumnya
                      Navigator.pop(context, {
                        'kode': _kodeController.text,
                        'nama': _namaController.text,
                        'harga': _hargaController.text,
                      });
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
