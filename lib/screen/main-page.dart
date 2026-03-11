// import 'package:flutter/material.dart';
// import 'profile_page.dart';
// import 'menu_list_page.dart';

// class MainPage extends StatefulWidget {
//   final String nama;
//   final String hobby;
//   const MainPage({super.key, required this.nama, required this.hobby});

//   @override
//   State<MainPage> createState() => _MainPageState();
// }

// class _MainPageState extends State<MainPage> {
//   int _selectedIndex = 0;

//   final List<String> _titles = ['Menu List', 'Profile'];

//   final List<Widget> _pages = const [MenuListPage(), ProfilePage(nama: userList.nama)];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         // 3. Panggil nama dengan widget.nama di sebelah title
//         title: Text('${_titles[_selectedIndex]} - Halo, ${widget.nama}'),
//         backgroundColor: const Color.fromARGB(255, 171, 193, 231),
//       ),
//       body: _pages[_selectedIndex],
//       bottomNavigationBar: BottomNavigationBar(
//         type: BottomNavigationBarType.fixed,
//         backgroundColor: Colors.blue[100], // Warna latar belakang
//         selectedItemColor: Colors.blueAccent, // Warna ikon & teks saat dipilih
//         unselectedItemColor: Colors.white,
//         currentIndex: _selectedIndex,
//         onTap: (index) {
//           setState(() {
//             _selectedIndex = index;
//           });
//         },
//         items: const [
//           BottomNavigationBarItem(
//             icon: Icon(Icons.calculate),
//             label: 'Menu List',
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.numbers_sharp),
//             label: 'Profile',
//           ),
//         ],
//       ),
//     );
//   }
// }
