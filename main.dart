import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Katalog Produk',
      theme: ThemeData(
        primarySwatch: Colors.blueGrey,
        scaffoldBackgroundColor: const Color(0xfff5f5f5),
        fontFamily: 'Poppins',
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<Map<String, String>> _produk = [
    { 'nama': 'Sepatu Keren', 'harga': 'Rp 260.000', 'gambar': 'assets/images/WhatsApp Image 2025-11-10 at 14.21.06.jpeg', 'deskripsi': 'Sepatu keren dengan desain modern dan bahan berkualitas tinggi. Nyaman dipakai untuk aktivitas sehari-hari.' }, { 'nama': 'Jam Tangan', 'harga': 'Rp 170.000', 'gambar': 'assets/images/WhatsApp Image 2025-11-10 at 14.22.19.jpeg', 'deskripsi': 'Jam tangan elegan dengan tali kulit dan fitur tahan air. Cocok untuk gaya formal maupun santai.' }, { 'nama': 'Tas Elegan', 'harga': 'Rp 270.000', 'gambar': 'assets/images/WhatsApp Image 2025-11-10 at 14.22.00.jpeg', 'deskripsi': 'Tas elegan dengan ruang penyimpanan luas dan desain minimalis. Cocok untuk kerja atau bepergian.' }, { 'nama': 'Jaket Keren', 'harga': 'Rp 180.000', 'gambar': 'assets/images/WhatsApp Image 2025-11-10 at 14.21.39.jpeg', 'deskripsi': 'Jaket keren dan stylish. Cocok untuk gaya santai.' }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Katalog Produk'),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 2,
      ),
      body: _selectedIndex == 0 ? _buildListView() : _buildGridView(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'List'),
          BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: 'Grid'),
        ],
      ),
    );
  }

  // 🔹 ListView Modern
  Widget _buildListView() {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: _produk.length,
      itemBuilder: (context, index) {
        final item = _produk[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 10),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          elevation: 4,
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () => _goToDetail(item),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.horizontal(left: Radius.circular(16)),
                  child: Image.asset(
                    item['gambar']!,
                    width: 120,
                    height: 120,
                    fit: BoxFit.cover,
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item['nama']!, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 6),
                        Text(
                          item['deskripsi']!,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(color: Colors.black54),
                        ),
                        const SizedBox(height: 8),
                        Text(item['harga']!, style: const TextStyle(fontSize: 16, color: Colors.blueGrey, fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // 🔹 GridView Modern
  Widget _buildGridView() {
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.75,
      ),
      itemCount: _produk.length,
      itemBuilder: (context, index) {
        final item = _produk[index];
        return GestureDetector(
          onTap: () => _goToDetail(item),
          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                        child: Image.asset(item['gambar']!, fit: BoxFit.cover, width: double.infinity),
                      ),
                      Positioned(
                        bottom: 8,
                        left: 8,
                        right: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.black54,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(item['nama']!, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                              Text(item['harga']!, style: const TextStyle(color: Colors.white70)),
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _goToDetail(Map<String, String> item) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => DetailPage(produk: item)));
  }
}

// 🔹 Halaman Detail Produk
class DetailPage extends StatelessWidget {
  final Map<String, String> produk;

  const DetailPage({super.key, required this.produk});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(produk['nama']!)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.asset(
                  produk['gambar']!,
                  height: 250,
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(produk['nama']!, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(produk['harga']!, style: const TextStyle(fontSize: 18, color: Colors.blueGrey, fontWeight: FontWeight.w600)),
            const SizedBox(height: 20),
            const Text('Deskripsi Produk', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(produk['deskripsi']!, style: const TextStyle(fontSize: 15, height: 1.5), textAlign: TextAlign.justify),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.shopping_cart_outlined),
                label: const Text('Tambahkan ke Keranjang'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
