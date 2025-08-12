import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';



class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState(); // Membuat state class dangan cara yang berbeda
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView( // memungkinkan konten di dalamnya dapat di-scroll (digulir) ketika konten tersebut melebihi ukuran ruang yang tersedia untuk ditampilkannya.
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                'assets/nike-4-logo-svg-vector.svg',
                width: 100,
                height: 100,
                colorFilter: ColorFilter.mode(Colors.black, BlendMode.srcIn),
              ),
              _buildHeader(),
              const SizedBox(height: 40),
              _buildEmailField(),
              const SizedBox(height: 20),
              _buildPasswordField(),
              const SizedBox(height: 30),
              _buildLoginButton(context),
              const SizedBox(height: 20),
              _buildSignupLink(context),
            ],
          ),
        ),
       ),
      ),
    );
  }

  final _formKey = GlobalKey<FormState>(); /*Dalam konteks formulir, GlobalKey memungkinkan kita untuk:

Mengidentifikasi widget Form secara unik.

Mengakses State dari widget Form tersebut, yang dalam hal ini adalah FormState. */
final TextEditingController _emailController = TextEditingController();
final TextEditingController _passwordController = TextEditingController();
bool _obscuretext = true;

Widget _buildHeader() {
  return const Column( // Membuat header
    children: [
      Text(
        "Welcome Back",
        style: TextStyle(
          fontSize: 32,
          fontStyle: FontStyle.italic,
          fontWeight: FontWeight.bold,
          color: Colors.black
        ),
      ),
      SizedBox(height: 10,),
      Text(
        "Login to Continue",
        style: TextStyle(fontSize: 18, color: Colors.black),
      )
    ],
  );
}

Widget _buildEmailField () { // masing2 field beda block ternyata ^^
  return TextFormField( // untuk input email
    controller: _emailController,
    decoration: InputDecoration(
      labelText: "Your Email",
      prefixIcon: const Icon(Icons.email, color: Colors.black,),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
    ),
    validator: (value) { // validasi input
      if (value == null || value.isEmpty) { 
        return "Email can't be null";
      } 
      if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {// RegExp adalah urutan karakter yang mendefinisikan sebuah pola pencarian. 
        return 'Invalid Format';
      } 

      return null;
      /*penjelasan diatas = jika value kosong maka muncul kan tulisan "Email can't be null, kemudian jika value/pengguna menginput format yang tidak valid maka akan mengembalikan/ memunculkan tulisan "Invalid format " */
    },
  );
}

Widget _buildPasswordField () {// Membuat input password
  return TextFormField(
    controller: _passwordController,
    decoration: InputDecoration(
      labelText: "Your Password",
      prefixIcon: Icon(Icons.password, color: Colors.black, ),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      suffixIcon: IconButton(
        icon: Icon(
          _obscuretext ? Icons.visibility_off : Icons.visibility,
        ),

        onPressed: () {
          setState(() {
            _obscuretext = !_obscuretext;
          });
        },
      ),
    ),
    obscureText: _obscuretext, //  menyembunyikan karakter yang diketik oleh pengguna seperti * dan • biasa digunakan untuk input password
    validator: (value) {
      if (value == null || value.isEmpty) {
        return "Password can't be null";
      }
      if (value.length < 6) {
        return "Password can't be less than 6 digit / character";
      }

      return null;
    },
    /*Penjelasan validasi diatas = Jika value atau pengguna tidak menghasilkan input apapun maka akan mengembalikan atau memunculkan teks "Password can't be null", kemudian jika seorang pengguna menginput password kurang dari 6 digit / karakter maka akan menghasilkan text "Password can't be less than 6 digit / character"*/
  );
}

// Membuat Login button

Widget _buildLoginButton(BuildContext context) {
  return ElevatedButton(
    onPressed: () {
      if (_formKey.currentState!.validate()) {
        Navigator.pushReplacementNamed(context, 'HomePage'); // mengganti (replace) rute saat ini dengan rute baru, dan menghapus rute saat ini dari stack navigasi.
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Login Successfully!"))
        );
      }
    }, 
    style: ElevatedButton.styleFrom(
     backgroundColor: Colors.black,
     padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 15),
     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30))
     ),
    child: const Text(
      'Login',
      style: TextStyle(color: Colors.white, fontSize: 18),
    ),
  );
}

Widget _buildSignupLink(BuildContext context) {
  return TextButton(
    onPressed: () {
      Navigator.pushNamed(context, 'RegisterPage'); // membawa pengguna dari halaman saat ini ke halaman baru, sambil mempertahankan halaman saat ini di dalam stack navigasi. 
    },
    child: const Text('Don\'t have account? Sign Up',
    style: TextStyle(color: Colors.black),
    ),
  );
}

}


