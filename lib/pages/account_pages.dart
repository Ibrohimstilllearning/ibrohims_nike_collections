import 'package:flutter/material.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              const SizedBox(height: 20,),
              _buildProfileSection(),
              const SizedBox(height: 30),
              _buildSettingSection(context)
            ],
          ),
        ),
      ),
    );
  }
  // MEMBUAT HEADER PROFIL
  Widget _buildProfileSection() {
    return Container(
      decoration: const BoxDecoration(
        
        gradient: LinearGradient(
          colors: [Colors.white, Colors.black],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.all(Radius.circular(15)),
      ),
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 16),
      child: Row(
        children: [
          ClipOval(
            child: Image.asset(
              'assets/edan.png',
              width: 100,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 20,),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                'Orang Ganteng',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 5,),
              Text(
                'orangganteng@example.com',
                style: TextStyle(color: Colors.white70),
              ),
            ],
          ),
        ],
      ),
    );
  }
  //MEMBUAT LIST MENU STTING
  Widget _buildSettingItem (
    BuildContext context,{
    required IconData icon,
    required String title,
    required VoidCallback onTap, // required itu harus wajib diisi bakal reusable
  }) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(15)),
      child: ListTile( // widget layout satu baris
        leading: Icon(icon, color: Colors.black, // layouting bagian kiri listTile biasa digunakan untuk tempat icon atau avatar
        
        size: 28,
        ),
        title: Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          color: Colors.grey,
          size: 16,
        ),
        onTap: onTap,
      ),
    );
  }
  // MENYUSUN MENU SETTING
  Widget _buildSettingSection(BuildContext context) {
    return Column(
      children: [
        _buildSettingItem(context,
          icon: Icons.person_outline,
          title: 'Profile',
          onTap: () {
            Navigator.pushNamed(context, 'AccountPage');
          },
        ),
        _buildSettingItem(context,
          icon: Icons.key_sharp,
          title: 'Change Password',
          onTap: () {
            Navigator.pushNamed(context, '/changepass');
          },
        ),
        _buildSettingItem(
          context, 
          icon: Icons.notifications_outlined, 
          title: 'Notifications', 
          onTap: () {
            Navigator.pushNamed(context, '/notifications');
          }
        ),
        _buildSettingItem(
          context, 
          icon: Icons.help_outlined, 
          title: 'Help & Support', 
          onTap: () {
            Navigator.pushNamed(context, '/help');
          }
        ),
        _buildSettingItem(
          context, 
          icon: Icons.logout, 
          title: 'Logout', 
          onTap: () {
            _showLogoutDialog(context);
          },
        ),
      ],
    );
  }

  void _showLogoutDialog (BuildContext context) {
    showDialog(
      context: context, 
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text(
            'Logout',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          content: const Text('Are you sure you wanna logout?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              }, 
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.pushNamed(context, 'LoginPage');
                ScaffoldMessenger.of(context).showSnackBar( // cara buat snackbar
                  const SnackBar(content: Text('Logout Successfully')),
                );
              }, 
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(0, 0, 0, 0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'Logout',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        );
      }
    );
  }
}