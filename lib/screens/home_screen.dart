import 'package:assignment3_crud/screens/add_products_screen.dart';
import 'package:assignment3_crud/screens/product_update_screen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<StatefulWidget> createState() {
    return _HomeScreenState();
  }
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // when user click FAB(Floating Action Button) button, this button will navigate to add new product screen
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddProductsScreen()),
          );
        },
        child: Icon(Icons.add, size: 40),
      ),
      // app bar start
      appBar: AppBar(
        title: Text(
          "Product Homepage",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      body: ListView.builder(
        itemCount: 10,
        padding: EdgeInsets.only(top: 5, bottom: 5),
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(),
            title: Text("This is product Name"),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Product Code"),
                Row(
                  spacing: 16,
                  children: [Text("Product Quantity"), Text("Unit Price")],
                ),
              ],
            ),
            trailing: PopupMenuButton<MenuOptions>(
              itemBuilder: (context) {
                return [
                  PopupMenuItem(
                    value: MenuOptions.update,
                    child: Text("Update"),
                  ),
                  PopupMenuItem(
                    value: MenuOptions.delete,
                    child: Text("Delete"),
                  ),
                ];
              },
              onSelected: (MenuOptions selectedOption) {
                if (selectedOption == MenuOptions.update) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductUpdateScreen(),
                    ),
                  );
                } else {
                  print("$selectedOption");
                }
              },
            ),
          );
        },
      ),
    );
  }
}

enum MenuOptions { update, delete }
