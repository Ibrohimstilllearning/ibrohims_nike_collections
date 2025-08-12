import 'package:flutter/material.dart';
class Product {
  final String name;
  final String description;
  final String imagePath;
  final String price;

  const Product({
    required this.name,
    required this.description,
    required this.imagePath,
    required this.price
  });
}

class Itemswidget extends StatelessWidget {
  Itemswidget({super.key});
  
  final List<Product> productList = [
     Product(
    name: 'Pants',
    description: 'Nike Tenisshorts',
    imagePath: 'assets/categories/1.jpeg',
    price: '\$55', // Harga bisa dimasukkan di sini juga
  ),
  Product(
    name: 'Tracksuits',
    description: 'Nike Tech Fleece',
    imagePath: 'assets/categories/2.jpeg',
    price: '\$120',
  ),
  Product(
    name: 'SB Dunk',
    description: 'Nike SB Dunk',
    imagePath: 'assets/categories/3.jpeg',
    price: '\$250',
  ),
  Product(
    name: 'Low Dunk',
    description: 'Nike Low Dunk',
    imagePath: 'assets/categories/4.jpeg',
    price: '\$215',
  ),
  ];
  
 @override
Widget build(BuildContext context) {
  // Gunakan GridView.builder untuk performa yang lebih baik
  return GridView.builder(
    itemCount: productList.length, // Jumlah item didapat dari panjang list
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,      // Jumlah kolom
      childAspectRatio: 0.68, // Aspek rasio item
      crossAxisSpacing: 10,   // Jarak horizontal antar item
      mainAxisSpacing: 10,    // Jarak vertikal antar item
    ),
    physics: const NeverScrollableScrollPhysics(),
    shrinkWrap: true,
    padding: const EdgeInsets.all(10), // Padding untuk seluruh grid
    itemBuilder: (context, index) {
      // Ambil satu produk berdasarkan index
      final product = productList[index];

      // Return widget Container Anda di sini
      return Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [ // Optional: Tambahkan bayangan agar lebih menarik
            BoxShadow(
              color: Colors.grey.withOpacity(0.2),
              spreadRadius: 1,
              blurRadius: 5,
            )
          ]
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, // Rata kiri untuk semua
          children: [
            // ... (Bagian diskon dan favorit) ...
            
            InkWell(
              onTap: () { Navigator.pushNamed(context, 'ItemsPage'); },
              child: Center( // Pusatkan gambar
                child: Image.asset(
                  product.imagePath, // <- Lebih jelas
                  height: 100,
                  width: 100,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const Spacer(), // Gunakan Spacer untuk mendorong konten ke bawah
            Text(
              product.name, // <- Lebih jelas
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 4),
            Text(
              product.description, // <- Lebih jelas
              style: const TextStyle(fontSize: 14, color: Colors.black54),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  product.price, // <- Lebih jelas
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const Icon(Icons.shopping_cart, size: 20),
              ],
            )
          ],
        ),
      );
    },
  );
}
}