import 'package:flutter/material.dart';

// void main() {
//   runApp(
//     MaterialApp(
//       home: Scaffold(
//         body: CategoriesWidget(),
//       ),
//     )
//   );
// }

class CategoriesWidget extends StatelessWidget {
  const CategoriesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    //List Kategori Yang akan ditamplkan
    final List<String> categories = [
      'Pants',
      'Tracksuits',
      'SB Dunk',
      'Low Dunk',
    ];
    

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for(int i = 0; i < categories.length; i++)
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 10),
            padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                ClipOval(
                  child: Image.asset(
                  'assets/categories/${i + 1}.jpeg',
                  width: 40,
                  height: 40,
                  
                ),
              ),
                
                const SizedBox(width: 10,),
                Text(
                  categories[i],
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}