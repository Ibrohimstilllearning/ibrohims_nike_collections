import 'package:flutter/material.dart';
import 'pages/login_pages.dart';
import 'pages/register_pages.dart';
import 'pages/account_pages.dart';
import 'pages/cart_pages.dart';
import 'pages/home_page.dart';
import 'pages/list_chat.dart';
import 'pages/detail_chat.dart';
import 'package:google_fonts/google_fonts.dart';
void main () {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp( // routing
      debugShowCheckedModeBanner: false,
      initialRoute: 'LoginPage', // untuk mengarahkan pengguna jika pengguna sudah login / untuk navigasi halaman
      routes: {
        'LoginPage' : (context) => const LoginPage(),
        'RegisterPage' : (context) => const RegisterPage(),
        'AccountPage' : (context) => const AccountPage(),
        'CartPage' : (context) => const CartPage(),
        'HomePage' : (context) => const HomePage(),
        'ListChat' : (context) => ListChatPage(),
        'ChatDetail' : (context) => ChatScreen(contactName: 'Nike Official'),
        },
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        textTheme: GoogleFonts.poppinsTextTheme(
          Theme.of(context).textTheme,
        )
      ),
    );
  }
}

