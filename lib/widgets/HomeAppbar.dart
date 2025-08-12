import 'package:flutter/material.dart';
import 'package:badges/badges.dart' as badges;
import 'package:flutter_svg/svg.dart';
class HomeAppBar extends StatelessWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(25),
      child: Row(
        children: [
          SvgPicture.asset(
            'assets/nike-4-logo-svg-vector.svg',
            width: 50,
            height: 50,
            colorFilter: ColorFilter.mode(Colors.black, BlendMode.srcIn),

          ),
          const Padding(
            padding: EdgeInsets.only(left: 20),
            child: Text(
              'Nike',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ),
          Spacer(),
          badges.Badge(
            badgeStyle: const badges.BadgeStyle(
              badgeColor: Colors.red,
              padding: EdgeInsets.all(7),
            ),
            badgeContent: const Text(
              '9',
              style: TextStyle(color: Colors.white),
            ),
            child: InkWell(
              onTap: () {
                Navigator.pushNamed(context, "ListChat");
              },
              child: const Icon(
                Icons.message_sharp,
                size: 32,
                color: Colors.black,
              ),
            ),
          )
        ],
      ),
    );
  }
}