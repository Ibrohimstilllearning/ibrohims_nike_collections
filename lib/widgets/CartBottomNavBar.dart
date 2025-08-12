import 'package:flutter/material.dart';

//Fungsi main() i-comment karena widget ini kemungkinan akan digunakan di widget lain
// void main() {
//   runApp(
//     MaterialApp(
//       home: Scaffold(
//         appBar: AppBar(title: Text("Test Widget")),
//         body: CartBottomNavBar(),
//       ),
//     ),
//   );
// }

class CartBottomNavBar extends StatefulWidget {
  const CartBottomNavBar({super.key});

  @override
  State<CartBottomNavBar> createState() => _CartBottomNavBarState();
}

class _CartBottomNavBarState extends State<CartBottomNavBar> {
  // Variabel state untuk melacak apakah tombol sedang ditekan
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      height: 140,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [ // Menggunakan const karena teksnya statis
                Text(
                  'Total:',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '\$100.0',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 25,
                    color: Colors.black,
                  ),
                )
              ],
            ),
            // GestureDetector untuk mendeteksi interaksi klik
            GestureDetector(
              onTapDown: (_) { // Saat jari menyentuh tombol
                setState(() {
                  _isPressed = true;
                });
              },
              onTapUp: (_) { // Saat jari dilepas dari tombol
                setState(() {
                  _isPressed = false;
                });
                // Tambahkan logika yang akan dijalankan saat tombol diklik di sini
                // Contoh: Navigator.push(context, MaterialPageRoute(builder: (context) => CheckoutPage()));
                print('Tombol Check Out diklik!');
              },
              onTapCancel: () { // Jika jari digeser keluar dari tombol sebelum dilepas
                setState(() {
                  _isPressed = false;
                });
              },
              // AnimatedScale untuk animasi skala (memperbesar/memperkecil)
              child: AnimatedScale(
                scale: _isPressed ? 0.95 : 1.0, // Skala 0.95 saat ditekan, 1.0 saat normal
                duration: const Duration(milliseconds: 150), // Durasi animasi
                curve: Curves.easeOut, // Kurva animasi
                child: Container(
                  alignment: Alignment.center,
                  height: 50, // Mengubah tinggi agar lebih terlihat
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: _isPressed ? Colors.black87 : Colors.black, // Warna berubah saat ditekan
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Check Out',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
