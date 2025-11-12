import 'package:flutter/material.dart';
import 'package:campnou_mobile/widgets/left_drawer.dart';

class ProductFormPage extends StatefulWidget {
  const ProductFormPage({super.key});

  @override
  State<ProductFormPage> createState() => _ProductFormPageState();
}

class _ProductFormPageState extends State<ProductFormPage> {
  final _formKey = GlobalKey<FormState>();
  String _name = "";
  int _price = 0;
  int _stock = 0;
  String _description = "";
  String _category = "Jersey";
  String _thumbnail = "";
  bool _isFeatured = false;

  final List<String> _categories = [
    'Jersey',
    'Sepatu',
    'Aksesoris',
    'Peralatan Latihan',
    'Lainnya'
  ];

  bool _isValidUrl(String url) {
    final Uri? uri = Uri.tryParse(url);
    return uri != null && (uri.isScheme('http') || uri.isScheme('https'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Form Tambah Produk"),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      drawer: const LeftDrawer(),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // === NAME ===
              TextFormField(
                decoration: InputDecoration(
                  labelText: "Nama Produk",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5.0),
                  ),
                ),
                maxLength: 255, // ✅ sesuai max_length Django
                onChanged: (value) => setState(() => _name = value),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Nama produk tidak boleh kosong!";
                  } else if (value.length < 3) {
                    return "Nama produk minimal 3 karakter!";
                  } else if (value.length > 255) {
                    return "Nama produk tidak boleh lebih dari 255 karakter!";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 10),

              // === PRICE ===
              TextFormField(
                decoration: InputDecoration(
                  labelText: "Harga Produk",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5.0),
                  ),
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) =>
                    setState(() => _price = int.tryParse(value) ?? 0),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Harga tidak boleh kosong!";
                  }
                  final price = int.tryParse(value);
                  if (price == null) return "Harga harus berupa angka!";
                  if (price <= 0) return "Harga harus lebih dari 0!";
                  if (price > 1000000000) return "Harga terlalu besar!";
                  return null;
                },
              ),
              const SizedBox(height: 10),

              // === STOCK ===
              TextFormField(
                decoration: InputDecoration(
                  labelText: "Stok Produk",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5.0),
                  ),
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) =>
                    setState(() => _stock = int.tryParse(value) ?? 0),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Stok tidak boleh kosong!";
                  }
                  final stock = int.tryParse(value);
                  if (stock == null) return "Stok harus berupa angka!";
                  if (stock < 0) return "Stok tidak boleh negatif!";
                  return null;
                },
              ),
              const SizedBox(height: 10),

              // === DESCRIPTION ===
              TextFormField(
                maxLines: 4,
                maxLength: 1000, // ✅ batas panjang teks
                decoration: InputDecoration(
                  labelText: "Deskripsi Produk",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5.0),
                  ),
                ),
                onChanged: (value) => setState(() => _description = value),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Deskripsi tidak boleh kosong!";
                  } else if (value.length < 10) {
                    return "Deskripsi minimal 10 karakter!";
                  } else if (value.length > 1000) {
                    return "Deskripsi terlalu panjang!";
                  }
                  return null;
                },
              ),

              // === CATEGORY ===
              DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  labelText: "Kategori Produk",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5.0),
                  ),
                ),
                initialValue: _category,
                items: _categories
                    .map((cat) => DropdownMenuItem(
                          value: cat,
                          child: Text(cat),
                        ))
                    .toList(),
                onChanged: (value) => setState(() => _category = value!),
              ),
              const SizedBox(height: 10),

              // === THUMBNAIL ===
              TextFormField(
                decoration: InputDecoration(
                  labelText: "URL Thumbnail (opsional)",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5.0),
                  ),
                ),
                onChanged: (value) => setState(() => _thumbnail = value),
                validator: (value) {
                  if (value != null && value.isNotEmpty && !_isValidUrl(value)) {
                    return "Masukkan URL valid (http/https)!";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 10),

              // === IS FEATURED ===
              SwitchListTile(
                title: const Text("Tandai sebagai produk unggulan"),
                value: _isFeatured,
                onChanged: (value) => setState(() => _isFeatured = value),
              ),
              const SizedBox(height: 20),

              // === SAVE BUTTON ===
              Center(
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text("Produk berhasil disimpan!"),
                          content: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Nama: $_name"),
                              Text("Harga: Rp $_price"),
                              Text("Stok: $_stock"),
                              Text("Deskripsi: $_description"),
                              Text("Kategori: $_category"),
                              Text("Thumbnail: $_thumbnail"),
                              Text(
                                  "Unggulan: ${_isFeatured ? "Ya" : "Tidak"}"),
                            ],
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text("OK"),
                            ),
                          ],
                        ),
                      );
                      _formKey.currentState!.reset();
                    }
                  },
                  child: const Text("Simpan"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
