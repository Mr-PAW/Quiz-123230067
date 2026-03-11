import 'package:flutter/material.dart';
import '../models/menu_model.dart';
import 'menu_list_page.dart';

class MenuDetailPage extends StatefulWidget {
  final Food menu;
  const MenuDetailPage({super.key, required this.menu});

  @override
  State<MenuDetailPage> createState() => _MenuDetailPageState();
}

class _MenuDetailPageState extends State<MenuDetailPage> {
  void _showSnackBar(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  void _buttonHelper() {
    _showSnackBar("Berhasil membeli ${widget.menu.name}");
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const MenuListPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.menu.name)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              widget.menu.image,
              width: double.infinity,
              height: 400,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 2. Judul & Info Dasar (Rating, Year, Genre)
                  Text(
                    widget.menu.name,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "${widget.menu.category} | ${widget.menu.calories} Calories",
                    style: const TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                  const SizedBox(height: 8),

                  // 3. Harga per Tiket
                  Text(
                    "Rp ${widget.menu.price}",
                    style: const TextStyle(
                      fontSize: 18,
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const Divider(height: 30),

                  // 4. Detail Produksi (Director & Cast)
                  const Text(
                    "Description :",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(widget.menu.description),
                  const SizedBox(height: 10),
                  //recipe
                  const Text(
                    "Recipe :",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(widget.menu.recipeUrl),
                  const SizedBox(height: 10),
                  //ingredients
                  const Text(
                    "Ingridents :",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(widget.menu.ingredients.join(", ")),
                  const Divider(height: 40),

                  // 8. Tombol Cek
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton.icon(
                      onPressed: _buttonHelper,
                      icon: const Icon(Icons.calculate),
                      label: Text("Beli ${widget.menu.name}"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
