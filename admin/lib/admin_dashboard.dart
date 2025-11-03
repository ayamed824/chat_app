import 'package:flutter/material.dart';
import 'add_product_page.dart';
import 'edit_product_page.dart';
import 'delete_product_page.dart';
import 'view_products_page.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Admin Dashboard"),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 15,
            mainAxisSpacing: 15,
            childAspectRatio: 1.3,
            children: [
              _buildDashboardButton(
                context,
                title: "Ajouter\nProduit",
                color: Colors.green,
                icon: Icons.add,
                page: const AddProductPage(),
              ),
              _buildDashboardButton(
                context,
                title: "Modifier\nProduit",
                color: Colors.orange,
                icon: Icons.edit,
                page: const ViewProductsPage(), // On modifie depuis View
              ),
              _buildDashboardButton(
                context,
                title: "Supprimer\nProduit",
                color: Colors.red,
                icon: Icons.delete,
                page: const DeleteProductPage(),
              ),
              _buildDashboardButton(
                context,
                title: "Afficher\nProduits",
                color: Colors.blue,
                icon: Icons.list,
                page: const ViewProductsPage(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDashboardButton(
    BuildContext context, {
    required String title,
    required Color color,
    required IconData icon,
    required Widget page,
  }) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 10),
        elevation: 5,
      ),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => page),
        );
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 35, color: Colors.white),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 15,
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
