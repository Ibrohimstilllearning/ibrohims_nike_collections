import 'package:flutter/material.dart';
import 'package:olshop/pages/detail_chat.dart';

class ListChatPage extends StatefulWidget {
  const ListChatPage({super.key});

  @override
  State<ListChatPage> createState() => _ListChatPageState();
}

class _ListChatPageState extends State<ListChatPage> {
  // 1. State untuk mengontrol tampilan pencarian
  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();

  // List asli yang tidak akan pernah berubah
  final List<Map<String, dynamic>> _allChats = [
    {
      'name': 'Nike Official',
      'message': 'Buruan Pesan Keburu Habis!',
      'time': '09:30',
      'avatar': 'assets/nike.jpeg',
      'unreadCount': 2,
    },
    {
      'name': 'Kanky Official',
      'message': 'Your account has been hacked',
      'time': '08:15',
      'avatar': 'assets/kanky.jpeg',
      'unreadCount': 0,
    },
    {
      'name': 'Adidas Store',
      'message': 'Diskon spesial untuk Anda!',
      'time': 'Kemarin',
      'avatar': 'assets/adidas.jpeg', // Ganti dengan path yang sesuai
      'unreadCount': 3,
    },
  ];

  // List untuk menampung hasil filter yang akan ditampilkan di UI
  late List<Map<String, dynamic>> _filteredChats;

  @override
  void initState() {
    super.initState();
    // Awalnya, list yang difilter berisi semua chat
    _filteredChats = _allChats;
    _searchController.addListener(_filterChats);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // 5. Logika untuk memfilter chat
  void _filterChats() {
    String query = _searchController.text.toLowerCase();
    setState(() {
      _filteredChats = _allChats.where((chat) {
        final chatName = chat['name']!.toLowerCase();
        final chatMessage = chat['message']!.toLowerCase();
        return chatName.contains(query) || chatMessage.contains(query);
      }).toList();
    });
  }

  void _openChat(Map<String, dynamic> chatData) {
    // Cari index chat di list asli untuk update unreadCount
    int originalIndex = _allChats.indexWhere((c) => c['name'] == chatData['name']);
    if (originalIndex != -1 && _allChats[originalIndex]['unreadCount'] > 0) {
      setState(() {
        _allChats[originalIndex]['unreadCount'] = 0;
      });
    }

    Navigator.of(context).push(MaterialPageRoute(
      builder: (context) => ChatScreen(
        contactName: chatData['name']!,
      ),
    ));
  }

  // 6. Fungsi untuk memulai dan menghentikan pencarian
  void _toggleSearch() {
    setState(() {
      _isSearching = !_isSearching;
      if (!_isSearching) {
        _searchController.clear();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // 2. Tampilkan TextField atau Judul berdasarkan state _isSearching
        title: _isSearching
            ? TextField(
                controller: _searchController,
                autofocus: true,
                decoration: const InputDecoration(
                  hintText: 'Cari pesan...',
                  border: InputBorder.none,
                ),
                style: const TextStyle(color: Colors.black, fontSize: 18),
              )
            : const Text(
                'List Chat',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                  color: Colors.black,
                ),
              ),
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
        // 3. Tampilkan ikon close atau search
        actions: [
          IconButton(
            icon: Icon(_isSearching ? Icons.close : Icons.search),
            onPressed: _toggleSearch,
          )
        ],
      ),
      body: Column(
        children: [
          // ... (Bagian tombol 'Semua' dan 'Belum Dibaca' bisa tetap di sini)
          Expanded(
            // 4. Gunakan list _filteredChats untuk membangun UI
            child: ListView.builder(
              itemCount: _filteredChats.length,
              itemBuilder: (context, index) {
                final chat = _filteredChats[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: AssetImage(chat['avatar']!),
                    radius: 25,
                  ),
                  title: Text(chat['name']!),
                  subtitle: Text(chat['message']!),
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(chat['time']!),
                      const SizedBox(height: 5),
                      if (chat['unreadCount'] > 0)
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            chat['unreadCount'].toString(),
                            style: const TextStyle(color: Colors.white, fontSize: 12),
                          ),
                        ),
                    ],
                  ),
                  onTap: () {
                    _openChat(chat);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}