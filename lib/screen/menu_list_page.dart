import 'package:flutter/material.dart';
import 'package:flutter_quiz/screen/menu_detail_page.dart';
import '../models/menu_model.dart';

class MenuListPage extends StatelessWidget {
  const MenuListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Food Menu",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.yellow,
      ),
      backgroundColor: const Color.fromARGB(255, 223, 223, 221),
      body: ListView.builder(
        itemCount: dummyFoods.length,
        itemBuilder: (context, index) {
          final menu = dummyFoods[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MenuDetailPage(menu: menu),
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Image.network(
                      menu.image,
                      width: 80,
                      height: 120,
                      fit: BoxFit.cover,
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            menu.name,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text("${menu.category} | ${menu.calories} Calories"),
                          const SizedBox(height: 10),
                          Text("Starts From Rp${menu.price}"),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.blue[100],
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.white,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),
            label: 'Menu List',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.numbers_sharp),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// Widget khusus tombol Add to List biar warnanya bisa berubah pas diklik
class AddToListButton extends StatefulWidget {
  const AddToListButton({super.key});

  @override
  State<AddToListButton> createState() => _AddToListButtonState();
}

class _AddToListButtonState extends State<AddToListButton> {
  bool isAdded = false;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        backgroundColor: isAdded ? Colors.blue : Colors.white,
        side: BorderSide(color: isAdded ? Colors.blue : Colors.black),
      ),
      onPressed: () {
        setState(() {
          isAdded = !isAdded;
        });
      },
      child: Text(
        isAdded ? "Added" : "Add to List",
        style: TextStyle(color: isAdded ? Colors.white : Colors.black),
      ),
    );
  }
}
