import 'package:flutter/material.dart';

// void main () {
//   runApp(
//     MaterialApp(
//       home: Scaffold (
//         body: CartAppBar(),
//       ),
//     )
//   );
// }
enum MenuOption { hapusSemua, bagikan }

class CartAppBar extends StatelessWidget  {
  const CartAppBar({super.key});

  @override
  Widget build (BuildContext context) {
    return Container(
      padding: EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 6,
            offset: Offset(0, 3)
          )
        ]
      ),
      child: Row(
        children: [
          InkWell(
            onTap : () {
              if (Navigator.of(context).canPop()) {
    Navigator.pop(context);
  } else {
    
    Navigator.pushReplacementNamed(context, 'HomePage');
  }
            },
            child: const Icon(
              Icons.arrow_back,
              size: 30,
              color: Colors.black,
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(left: 20),
            child: Row(
              mainAxisSize: MainAxisSize.min, // supaya lebarnya menyesuaikan isi
              children: [
                Icon(
                  Icons.shopping_cart,
                  size: 26,
                  color: Colors.black,
                ),
                SizedBox(width: 8,), // Jarak antara ikon dan teks
                Text(
                  'Cart',
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: Colors.black
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),// mengatur jarak secara dinamis. 
          PopupMenuButton<MenuOption> (
            icon: const Icon(
              Icons.more_vert,
              size: 30,
              color: Colors.black,
            ),
            onSelected: (MenuOption item) {
              switch (item) {
                case MenuOption.hapusSemua:
                  print('Hapus Semua');
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Semua Item Dihapus!'))
                  );
                  break;
                case MenuOption.bagikan:
                print('Bagikan');
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Keranjang dibagikan!'))
                );
                break;
              }
            },
            itemBuilder: (BuildContext context) => <PopupMenuEntry<MenuOption>> [
              const PopupMenuItem<MenuOption>(
                value: MenuOption.hapusSemua,
                child: Text('Hapus Semua Item'),
              ),
              const PopupMenuItem<MenuOption>(
                value: MenuOption.bagikan,
                child: Text('Bagikan Keranjang'),
              )
            ],
          )
        ],
      ),
    );
  }
}