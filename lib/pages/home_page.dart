import 'package:flutter/material.dart';
import 'package:olshop/pages/account_pages.dart';
import 'package:olshop/pages/cart_pages.dart';
import 'package:olshop/widgets/CategoriesWidget.dart';
import 'package:olshop/widgets/HomeAppbar.dart';
import 'package:olshop/widgets/ItemsWidget.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';

// SARAN: Struktur main() yang lebih umum dan bersih


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();

  // Daftar halaman untuk PageView
  final List<Widget> _pages = const [
    HomePageContent(),
    CartPage(),
    AccountPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        children: _pages,
      ),
      bottomNavigationBar: CurvedNavigationBar(
        // FIX 1: Atur warna bar menjadi putih atau warna terang lainnya.
        color: Colors.white,
        // FIX 2: Buat background di belakang kurva menjadi transparan
        // agar warna body Scaffold (yang kita atur di ThemeData) terlihat.
        backgroundColor: Colors.transparent,
        height: 70,
        // Atur warna ikon agar kontras dengan warna bar
        items: const [
          Icon(Icons.home, size: 30, color: Colors.black87),
          Icon(Icons.shopping_cart, size: 30, color: Colors.black87),
          Icon(Icons.account_circle_sharp, size: 30, color: Colors.black87)
        ],
        index: _currentIndex,
        onTap: (index) {
          // Tidak perlu setState di sini karena onPageChanged sudah menanganinya
          // Cukup pindahkan halaman
          _pageController.jumpToPage(index);
        },
      ),
    );
  }
}

class HomePageContent extends StatelessWidget {
  const HomePageContent({super.key});

  @override
  Widget build(BuildContext context) {
    // Gunakan SingleChildScrollView agar bisa di-scroll jika kontennya panjang
    return SingleChildScrollView(
      child: Column(
        children: [
          const HomeAppBar(),
          Container(
            padding: const EdgeInsets.only(top: 15),
            // FIX 3: Hapus warna latar belakang hitam di sini.
            // Biarkan warna dari scaffoldBackgroundColor (di ThemeData) yang mengambil alih.
            // Warna ini yang akan kontras dengan navigation bar putih.
            decoration: const BoxDecoration(
              // Jika masih ingin ada container dengan warna berbeda, pastikan bukan hitam
              color: Color(0xFFEDECF2),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(35),
                topRight: Radius.circular(35)
              ),
            ),
            child: Column(
              children: [
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 15),
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    children: [
                      const Padding(
                        padding: EdgeInsets.only(right: 15),
                        child: Icon(Icons.search, color: Colors.grey),
                      ),
                      Expanded(
                        child: TextFormField(
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            hintText: "Search Here....",
                          ),
                        ),
                      ),
                      const Icon(
                        Icons.camera_alt,
                        size: 27,
                        color: Colors.black,
                      ),
                    ],
                  ),
                ),
                Container(
                  alignment: Alignment.centerLeft,
                  margin: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                  child: const Text(
                    'Categories',
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      // FIX 4: Pastikan warna teks kontras dengan latar belakang baru
                      color: Colors.black,
                    ),
                  ),
                ),
                const CategoriesWidget(),
                Container(
                  alignment: Alignment.centerLeft,
                  margin: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
                  child: Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(right: 15),
                        child: Icon(Icons.filter),
                      ),
                      Text(
                        "Best Selling",
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          color: Colors.black
                        ),
                      ),
                    ],
                  ),
                ),
                Itemswidget(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}